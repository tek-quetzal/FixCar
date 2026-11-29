<%@ page contentType="text/html;charset=UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<c:set var="contextPath" value="${pageContext.request.contextPath}" />
<!DOCTYPE html>
<html lang="ru">
<head>
    <meta charset="UTF-8">
    <title>Таблица заказов</title>
    <link rel="stylesheet" href="${contextPath}/css/style.css">
</head>
<body>
<%@ include file="/WEB-INF/jsp/header.jsp" %>

<%@ include file="/WEB-INF/jsp/validation-error.jsp" %>


<c:choose>
    <c:when test="${empty cars}">
        <p>Заказов не найдено</p>
        <a class="create__button" href="${contextPath}/orders?action=create">Добавить заказ</a>
    </c:when>


    <c:otherwise>
        <table class="tables">
            <caption>Таблица заказов</caption>
            <tr>
                <th>№</th>
                <th>Описание</th>
                <th>Цена</th>
                <th>Статус</th>
                <th>Автомобиль</th>
                <th>Механик</th>
                <th></th>
                <th></th>
            </tr>

            <c:forEach var="order" items="${orders}" varStatus="status">
                <tr>
                    <td>${status.count}</td>
                    <td><c:out value ="${order.description}" /></td>
                    <td><c:out value ="${order.cost}" /></td>
                    <td><c:out value ="${order.status.getRuStatus()}" /></td>
                    <td>
                        <c:out value ="${order.car.brand}" />
                        <c:out value ="${order.car.model}" />
                        <c:out value ="${order.car.licensePlate}" />
                    </td>
                    <td><c:out value ="${order.mechanic.name}" /></td>
                    <td>
                        <a class="change__button" href="${contextPath}/orders?id=${order.id}&action=change">Изменить</a>
                    </td>
                    <td>
                        <form class="delete" action="${contextPath}/orders" method="post"
                              onsubmit="return confirm('Точно удалить заказ?');">
                            <input type="hidden" name="action" value="delete">
                            <input type="hidden" name="id" value="${order.id}">
                            <input type="hidden" name="carId" value="${param.carId}">
                            <input type="hidden" name="status" value="${param.status}">
                            <input type="hidden" name="mechanicId" value="${param.mechanicId}">
                            <button class="delete__button" type="submit">Удалить</button>
                        </form>
                    </td>
                </tr>
            </c:forEach>
        </table>
        <a class="create__button" href="${contextPath}/orders?action=create">Добавить заказ</a>
    </c:otherwise>
</c:choose>

<form action="${contextPath}/orders" method="get" class="filter-form">
    <select name="carId" class="filter-form__select">
        <option value="">Выберите автомобиль для фильтра</option>
        <c:forEach var="car" items="${cars}">
            <option value="${car.id}" ${car.id == param.carId ? 'selected' : ''}>
                <c:out value="${car.brand}"/>
                <c:out value="${car.model}"/>
                <c:out value="${car.licensePlate}"/>
            </option>
        </c:forEach>
    </select>
    <select name="mechanicId" class="filter-form__select">
        <option value="">Выберите механика для фильтра</option>
        <c:forEach var="mechanic" items="${mechanics}">
            <option value="${mechanic.id}" ${mechanic.id == param.mechanicId ? 'selected' : ''}>
                <c:out value="${mechanic.name}"/>
            </option>
        </c:forEach>
    </select>
    <select name="status" class="filter-form__select">
        <option value="">Выберите статус для фильтра</option>
        <c:forEach var="status" items="${statuses}">
            <option value="${status}" ${status == param.status ? 'selected' : ''}>
                <c:out value="${status.getRuStatus()}"/>
            </option>
        </c:forEach>
    </select>
    <button type="submit" class="filter-form__btn">Найти</button>
    <c:if test="${not empty param.carId || not empty param.mechanicId || not empty param.status}">
        <a href="${contextPath}/orders" class="filter-form__reset">Сбросить фильтр</a>
    </c:if>
</form>
</body>


</html>