# FixCar

FixCar — небольшое веб-приложение для работы автосервиса. Проект позволяет вести список клиентов, их автомобилей, механиков и заказов на ремонт.


## Возможности
- добавление, изменение и удаление клиентов;
- добавление, изменение и удаление автомобилей;
- создание, изменение и удаление заказов;

- просмотр автомобилей конкретного клиента;
- фильтрация заказов по автомобилю, механику и статусу;
- фильтрация автомобилей по клиенту;

- проверка данных и вывод сообщений об ошибках.


## Технологии

Java 26, Maven, PostgreSQL, JDBC, HikariCP, Jakarta Servlet 6.1, JSP и JSTL, Apache Tomcat 11.

## Настройка базы данных

1. Создать в PostgreSQL базу данных `fixcar`.
2. Выполнить скрипт `database/src/main/resources/sql/tables.sql`.
3. Чтобы добавить примеры записей, выполнить `database/src/main/resources/sql/test_data.sql`.(не обязательно)

**Важно:** оба скрипта могут удалить существующие данные: `tables.sql` пересоздаёт таблицы, а `test_data.sql` очищает их перед заполнением.

## Настройка подключения к базе данных

В папке `database/src/main/resources` создать файл `access.properties`:

```properties
db.url=jdbc:postgresql://localhost:5432/fixcar
db.login=your_login
db.password=your_password
```

Вместо `your_password` и `your_login` указать пароль и логин своего пользователя PostgreSQL.
## Запуск проекта

Для запуска проекта используется Tomcat 11 и плагин Smart Tomcat в IntelliJ IDEA.

### 1. Скачать Tomcat 11

1. Открыть [страницу загрузки Tomcat 11](https://tomcat.apache.org/download-11).
2. В разделе `Binary Distributions` скачать архив Tomcat 11 для Windows.
3. Распаковать архив, например, в `C:\Tomcat`.

После распаковки должна появиться папка вида `apache-tomcat-11.x.x`. Это и есть папка Tomcat, путь к которой понадобится дальше.

### 2. Установить Smart Tomcat

1. Открыть настройки IntelliJ IDEA: `File -> Settings`.
2. Перейти в раздел `Plugins`, открыть вкладку `Marketplace`.
3. Найти плагин `Smart Tomcat` и нажать `Install`.

### 3. Добавить Tomcat в настройки плагина

1. Открыть `Run → Edit Configurations`.
2. Нажать `+` и выбрать `Smart Tomcat`.
3. В поле `Tomcat Server` нажать `Configure` и добавить ранее распакованный Tomcat 11.
4. Выбрать добавленный сервер и заполнить остальные поля:

|Поле|Значение|
|---|---|
|Tomcat Server|	Добавленный Tomcat 11|
|Deployment Directory|	web/src/main/webapp|
|Classpath module|	web|
|Context Path|	/fixcar|
|Server Port|	8080|

5. Сохранить конфигурацию и нажать Run.

После запуска открыть http://localhost:8080/fixcar/.
