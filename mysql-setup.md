# MySQL Setup for InkFlow

## 1. Update Credentials in application.properties

Change these lines to match your MySQL setup:

```properties
spring.datasource.username=YOUR_MYSQL_USERNAME
spring.datasource.password=YOUR_MYSQL_PASSWORD
```

## 2. Common MySQL Configurations

### Default MySQL (XAMPP/WAMP):
```properties
spring.datasource.username=root
spring.datasource.password=
```

### MySQL Workbench Default:
```properties
spring.datasource.username=root
spring.datasource.password=root
```

### Custom MySQL:
```properties
spring.datasource.username=your_username
spring.datasource.password=your_password
```

## 3. Start the Application

```cmd
cd e:\blogapp\springapp
mvn clean package -DskipTests
java -jar target\blogapp-0.0.1-SNAPSHOT.jar
```

## 4. Verify Database Connection

Check MySQL Workbench for these auto-created tables:
- `blogs`
- `comments` 
- `reports`
- `app_user`

## 5. Troubleshooting

**Connection refused:**
- Ensure MySQL service is running
- Check port 3306 is available
- Verify username/password

**Database not found:**
- The `createDatabaseIfNotExist=true` parameter will auto-create the database
- Or manually create: `CREATE DATABASE blogdb;`