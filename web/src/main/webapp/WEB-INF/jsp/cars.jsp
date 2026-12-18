<%@ page contentType="text/html;charset=UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<c:set var="contextPath" value="${pageContext.request.contextPath}" />
<!DOCTYPE html>
<html lang="ru">
<head>
    <meta charset="UTF-8">
    <title>Таблица автомобилей</title>
    <link rel="stylesheet" href="${contextPath}/css/style.css">
</head>
<body>
<%@ include file="/WEB-INF/jsp/header.jsp" %>

<%@ include file="/WEB-INF/jsp/validation-error.jsp" %>


<c:choose>
    <c:when test="${empty cars}">
        <p>Машин не найдено</p>
        <a class="create__button" href="${contextPath}/cars?action=create&filterOwnerId=${param.filterOwnerId}">Добавить машину</a>
    </c:when>

    <c:otherwise>
    <div class="table-wrapper">
        <table class="table">
            <caption>Таблица автомобилей</caption>
            <thead>
                <tr>
                    <th>№</th>
                    <th>Бренд</th>
                    <th>Модель</th>
                    <th>Год выпуска</th>
                    <th>Номерной знак</th>
                    <th>Владелец автомобиля</th>
                    <th></th>
                    <th></th>
                </tr>
            </thead>
            <tbody>
                <c:forEach var="car" items="${cars}" varStatus="status">
                    <tr>
                        <td>${status.count}</td>
                        <td><c:out value ="${car.brand}" /></td>
                        <td><c:out value ="${car.model}" /></td>
                        <td><c:out value ="${car.year}" /></td>
                        <td><c:out value ="${car.licensePlate}" /></td>
                            <c:forEach var="client" items="${clients}">
                                <c:if test="${client.id == car.ownerId}">
                                    <td>
                                    <c:out value="${client.name}"/>
                                    (<c:out value="${client.phone}"/>)
                                    </td>
                                </c:if>
                            </c:forEach>
                        <td>
                            <a class="change__button" href="${contextPath}/cars?id=${car.id}&action=change&filterOwnerId=${param.filterOwnerId}">Изменить</a>
                        </td>
                        <td>
                            <form class="delete" action="${contextPath}/cars" method="post"
                                  onsubmit="return confirm('Точно удалить машину?');">
                                <input type="hidden" name="id" value="${car.id}">
                                <input type="hidden" name="action" value="delete">
                                <input type="hidden" name="filterOwnerId" value="${param.filterOwnerId}">
                                <button class="delete__button" type="submit">Удалить</button>
                            </form>
                        </td>
                    </tr>
                </c:forEach>
            </tbody>
        </table>
    </div>
        <a class="create__button" href="${contextPath}/cars?action=create&filterOwnerId=${param.filterOwnerId}">Добавить машину</a>
    </c:otherwise>
</c:choose>



<div class="filter">
    <form action="${contextPath}/cars" method="get" class="filter-form">
        <select name="filterOwnerId" class="filter-form__select">
            <option value="">Выберите владельца для фильтра</option>
            <c:forEach var="client" items="${clients}">
                <option value="${client.id}" ${client.id == param.filterOwnerId ? 'selected' : ''}>
                    <c:out value="${client.name}"/>
                    (<c:out value="${client.phone}"/>)
                </option>
            </c:forEach>
        </select>
        <button type="submit" class="filter-form__btn">Найти</button>
        <c:if test="${not empty param.filterOwnerId}">
            <a href="${contextPath}/cars" class="filter-form__reset">Сбросить фильтр</a>
        </c:if>
    </form>
</div>
</body>


</html>