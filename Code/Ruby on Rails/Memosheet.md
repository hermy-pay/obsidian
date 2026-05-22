## **Ruby on Rails Core Principles**

### **1. MVC Architecture (Model-View-Controller)**

RoR is based on the **MVC pattern**, which separates the application into three interconnected components:

- **Model**: Handles the data and the logic behind it. Communicates with the database.
- **View**: Manages the display, the UI, and how the data is presented to the user.
- **Controller**: Coordinates the interaction between the Model and View, processing user input and returning the output.

### **2. DRY (Don't Repeat Yourself)**

The **DRY** principle focuses on reducing repetition of code. RoR encourages reusability through:

- Shared helpers
- Concerns for shared logic
- Partial views for rendering repeatable HTML

### **3. Convention Over Configuration (CoC)**

RoR uses **sensible defaults** to reduce the need for configuration files:

- File and folder structures follow predictable naming conventions.
- Models are automatically linked to database tables.
- Conventionally named controller methods (like `index`, `show`, `new`) reduce the need for custom routes.

### **4. RESTful Design**

RoR encourages building applications in a **RESTful** way:

- Resources (like models) map to HTTP verbs (`GET`, `POST`, `PUT`, `DELETE`).
- Actions in controllers follow REST conventions (e.g., `index`, `show`, `create`, `update`, `destroy`).

### **5. Active Record (ORM)**

RoR’s **Active Record** is an ORM (Object Relational Mapping) system:

- Models are represented as Ruby objects.
- Handles database operations (CRUD - Create, Read, Update, Delete).
- Automatically links objects to database tables based on class names.

### **6. Asset Pipeline**

The **Asset Pipeline** manages assets like JavaScript, CSS, and images:

- Preprocessing (e.g., using SASS, CoffeeScript).
- Bundling and minifying assets for faster load times.
- Easy asset versioning to prevent caching issues.

### **7. Routing System**

RoR has a flexible **routing system** that connects HTTP requests to controller actions:

- Routes are defined in the `config/routes.rb` file.
- Resources can be nested for logical grouping.
- Provides RESTful routes automatically with `resources`.

### **8. Gems & Bundler**

RoR’s package management system:

- **Gems** are libraries or plugins that extend the functionality of a Rails app.
- **Bundler** manages dependencies through the `Gemfile`.

### **9. Migrations**

RoR handles database schema changes via **migrations**:

- Migrations allow you to evolve the database schema over time.
- Migrations are versioned, enabling easy rollback or forward.

### **10. Scaffolding**

Rails offers **scaffolding** tools that quickly generate models, views, and controllers:

- Speeds up development by creating basic CRUD functionality.
- Commands like `rails generate scaffold` help create all required components quickly.

### **11. Security by Default**

RoR comes with several built-in security features:

- **CSRF protection**: Automatically includes CSRF tokens in forms.
- **SQL Injection protection**: By using Active Record and ORM, SQL queries are automatically sanitized.
- **XSS protection**: Auto-escapes variables when rendering HTML.