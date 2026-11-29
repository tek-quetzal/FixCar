<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<c:set var="contextPath" value="${pageContext.request.contextPath}" />
<!DOCTYPE html>
<html lang="ru">
<head>
    <meta charset="UTF-8">
    <title>FixCar</title>
    <link rel="stylesheet" href="${contextPath}/css/style.css">
</head>
<body>
    <%@ include file="/WEB-INF/jsp/header.jsp" %>

    <%@ include file="/WEB-INF/jsp/validation-error.jsp" %>


    <c:choose>
        <c:when test="${empty clients}">
            <p>Клиентов не найдено</p>
            <a class="create__button" href="${contextPath}/clients?action=create">Добавить клиента</a>
        </c:when>


        <c:when test="${not empty clients}">
            <table class="tables">
                <caption>Таблица клиентов</caption>
                    <tr>
                        <th>№</th>
                        <th>Имя</th>
                        <th>Номер телефона</th>
                        <th></th>
                        <th></th>
                        <th></th>

                    </tr>
                <c:forEach var="client" items="${clients}" varStatus="status">
                    <tr>
                        <td>${status.count}</td>
                        <td><c:out value ="${client.name}" /></td>
                        <td><c:out value ="${client.phone}" /></td>
                        <td>
                            <a href="${contextPath}/cars?ownerId=${client.id}" class=change__button" >Автомобили клиента</a>
                        </td>

                        <td>
                            <a class="change__button" href="${contextPath}/clients?id=${client.id}&action=change">Изменить</a>
                        </td>
                        <td>
                            <form class="delete" action="${contextPath}/clients" method="post"
                                  onsubmit="return confirm('Точно удалить клиента?');">
                                <input type="hidden" name="id" value="${client.id}">
                                <input type="hidden" name="action" value="delete">
                                <button class="delete__button" type="submit">Удалить</button>
                            </form>
                        </td>
                    </tr>
                </c:forEach>
            </table>
            <a class="create__button" href="${contextPath}/clients?action=create">Добавить клиента</a>
        </c:when>

    </c:choose>


</body>


</html>