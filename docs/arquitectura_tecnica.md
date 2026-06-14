# **Documento de Arquitectura y Diseño Técnico**

**Proyecto:** FreshHabits (App para el Cese del Tabaquismo)

**Plataformas:** iOS y macOS (Nativo)

## **1\. Visión General del Sistema**

FreshHabits es una aplicación nativa para el ecosistema Apple diseñada para ayudar a los usuarios a superar la adicción a la nicotina mediante gamificación, seguimiento de estadísticas y desvío cognitivo en tiempo real.

La característica principal (Core) es el **Botón S.O.S.**, el cual utiliza Inteligencia Artificial (Gemini API) para generar retos instantáneos basados en los hábitos saludables preferidos del usuario en momentos de pánico o "craving".

## **2\. Stack Tecnológico**

* **Frontend (UI/UX):** Swift y SwiftUI. Permite construir una interfaz fluida, con animaciones suaves y compartir el 100% del código visual entre iOS (iPhone/iPad) y macOS.  
* **Arquitectura de la App:** MVVM (Model-View-ViewModel).  
* **Almacenamiento Local:** SwiftData. Garantiza que la app funcione offline para el registro rápido de eventos y visualización de progreso.  
* **Backend y Sincronización:** **Python y FastAPI**. Desplegado en **Google Cloud Platform (GCP)** utilizando **Cloud Run** (para un backend serverless altamente escalable) y **Cloud SQL** (PostgreSQL) como base de datos transaccional central.  
* **Inteligencia Artificial:** API de Google Gemini, consumida exclusivamente a través del backend en FastAPI para garantizar la máxima seguridad de las claves de API.

## **3\. Autenticación de Usuarios (Identity)**

Tal como se definió, la aplicación requiere la creación de una cuenta desde el inicio para garantizar la persistencia de datos en la nube de Google Cloud y el seguimiento a largo plazo.

* **Sign in with Apple:** Método principal y recomendado. Ofrece una experiencia de un solo toque (One-Tap), oculta el correo si el usuario lo desea por privacidad, y reduce drásticamente la fricción inicial. El token JWT devuelto por Apple se envía al backend de FastAPI para su validación.  
* **Correo Electrónico y Contraseña:** Método secundario para usuarios que prefieran el registro tradicional.  
* **Flujo:** Al abrir la app por primera vez, el usuario verá la pantalla de Onboarding seguida de un Auth Wall que lo invitará a crear su perfil. Una vez autenticado, el backend FastAPI le expedirá un Token de Sesión seguro para sus futuras peticiones.

## **4\. Flujo de Comunicación del Botón S.O.S. (Gamificación e IA)**

Para proteger la API Key de Gemini y garantizar la seguridad, el flujo técnico es el siguiente:

1. **Activación:** El usuario experimenta ansiedad y pulsa el Botón S.O.S. en la interfaz (View).  
2. **Mitigación Inmediata (Client-Side):** El ViewModel ordena a la vista mostrar una animación de respiración guiada de inmediato para calmar al usuario.  
3. **Petición al Servidor (Backend):** La app hace un llamado (HTTP POST) al endpoint seguro construido en **FastAPI (alojado en Cloud Run)**. Se envía un payload con el userId y una lista de los hábitos registrados por el usuario.  
4. **Procesamiento IA (FastAPI):** \* El servidor en Python ensambla un prompt dinámico. *Ejemplo: "El usuario siente deseo de fumar. Sus hábitos favoritos son caminar, beber agua y dibujar. Genera un reto de gamificación de 3 minutos para distraerlo. Responde en JSON con el título y la descripción del reto."*  
   * El servidor de FastAPI hace la petición a la **API de Gemini**.  
5. **Respuesta (Client-Side):** La app recibe el JSON desde FastAPI, detiene la animación de respiración y renderiza la "Tarjeta de Reto".  
6. **Resolución:** Si el usuario completa el reto, el ViewModel registra un evento de "Victoria" en SwiftData y lo sincroniza mediante una petición REST hacia la base de datos PostgreSQL.

## **5\. Modelo de Datos (Base de Datos)**

La estructura de datos se divide en tres entidades principales para facilitar el sistema de contadores y estadísticas. Estas entidades existirán localmente en SwiftData y en tablas relacionales dentro de PostgreSQL en Cloud SQL:

### **Entidad: User**

Guarda el estado global del usuario.

* id: UUID (String)  
* quitDate: Date (El "Día D" en que dejó la nicotina)  
* currentLevel: Int (Nivel actual de gamificación)

### **Entidad: Habit**

Catálogo de hábitos del usuario que alimenta el contexto para Gemini.

* id: UUID (String)  
* userId: UUID (Relación con el usuario)  
* title: String (Ej. "Beber un vaso de agua fría")  
* category: String (Ej. "Físico", "Mental", "Nutrición")  
* isActive: Boolean

### **Entidad: EventLog (El Registro de Actividad)**

Registra tanto las veces que se superó el antojo como las recaídas.

* id: UUID (String)  
* userId: UUID (Relación con el usuario)  
* timestamp: Date  
* eventType: Enum (.victory [superó antojo], .relapse [consumió nicotina])  
* triggerContext: String (Contexto del momento de pánico: estrés, aburrimiento, social)  
* aiChallengeCompleted: Boolean (Si fue derivado del botón S.O.S.)

## **6\. Consideraciones de Seguridad y Rendimiento**

* **Offline-First y Sincronización:** Todas las lecturas y escrituras de eventos (EventLog) se hacen primero en SwiftData de forma local. Un Background Task se encarga de sincronizar con el backend de **FastAPI mediante peticiones REST** cuando haya internet, asegurando que la base de datos PostgreSQL siempre esté actualizada.  
* **Seguridad de IA:** Las peticiones a Gemini jamás deben hacerse desde el código de iOS. Siempre pasan por el entorno seguro de FastAPI, donde la API Key de Gemini está guardada de forma segura usando Google Cloud Secret Manager.  
* **Privacidad y Autorización:** Dado que se maneja información de salud, los endpoints en FastAPI verificarán que el token JWT del usuario corresponda al userId de los datos solicitados. Un usuario jamás podrá acceder o modificar los datos de otro.