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


<c:url value="/orders" var="createUrl">
    <c:param name="action" value="create"/>
    <%@include file="/WEB-INF/jsp/order-table-filter.jsp"%>
</c:url>


<c:choose>
    <c:when test="${empty orders}">
        <p>Заказов не найдено</p>
        <a class="create__button" href="${createUrl}">Добавить заказ</a>
    </c:when>


    <c:otherwise>
    <div class="table-wrapper">
        <table class="table">
            <caption>Таблица заказов</caption>
            <thead>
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
            </thead>
            <tbody>
                <c:forEach var="order" items="${orders}" varStatus="status">
                    <tr>
                        <td>${status.count}</td>
                        <td class="order-description--td"><c:out value ="${order.description}" /></td>
                        <td><c:out value ="${order.cost}" /></td>
                        <td><c:out value ="${order.status.getRuStatus()}" /></td>
                        <td>
                            <c:out value ="${order.car.brand}" />
                            <c:out value ="${order.car.model}" />
                            <c:out value ="(${order.car.licensePlate})" />
                        </td>
                        <td><c:out value ="${order.mechanic.name}" /></td>
                        <td>
                            <c:url value="/orders" var="backUrl">
                                <c:param name="action" value="change"/>
                                <c:param name="id" value="${order.id}"/>
                                <%@include file="/WEB-INF/jsp/order-table-filter.jsp"%>
                            </c:url>
                            <c:if test="${order.status.name() == 'IN_PROGRESS'}">
                                <a class="change__button" href="${backUrl}">Изменить</a>
                            </c:if>
                        </td>
                        <td>
                            <form class="delete" action="${contextPath}/orders" method="post"
                                  onsubmit="return confirm('Точно удалить заказ?');">
                                <input type="hidden" name="action" value="delete">
                                <input type="hidden" name="id" value="${order.id}">
                                <input type="hidden" name="fCarId" value="${param.fCarId}">
                                <input type="hidden" name="fStatus" value="${param.fStatus}">
                                <input type="hidden" name="fMechanicId" value="${param.fMechanicId}">
                                <button class="delete__button" type="submit">Удалить</button>
                            </form>
                        </td>
                    </tr>
                </c:forEach>
        </tbody>
        </table>
    </div>
        <a class="create__button" href="${createUrl}">Добавить заказ</a>
    </c:otherwise>
</c:choose>



<div class="filter">
    <form action="${contextPath}/orders" method="get" class="filter-form">
        <select name="fCarId" class="filter-form__select">
            <option value="">Выберите автомобиль для фильтра</option>
            <c:forEach var="car" items="${cars}">
                <option value="${car.id}" ${car.id == param.fCarId ? 'selected' : ''}>
                    <c:out value="${car.brand}"/>
                    <c:out value="${car.model}"/>
                    (<c:out value="${car.licensePlate}"/>)
                </option>
            </c:forEach>
        </select>
        <select name="fMechanicId" class="filter-form__select">
            <option value="">Выберите механика для фильтра</option>
            <c:forEach var="mechanic" items="${mechanics}">
                <option value="${mechanic.id}" ${mechanic.id == param.fMechanicId ? 'selected' : ''}>
                    <c:out value="${mechanic.name}"/>
                </option>
            </c:forEach>
        </select>
        <select name="fStatus" class="filter-form__select">
            <option value="">Выберите статус для фильтра</option>
            <c:forEach var="status" items="${statuses}">
                <option value="${status}" ${status == param.fStatus ? 'selected' : ''}>
                    <c:out value="${status.getRuStatus()}"/>
                </option>
            </c:forEach>
        </select>
        <button type="submit" class="filter-form__btn">Найти</button>
        <c:if test="${not empty param.fCarId || not empty param.fMechanicId || not empty param.fStatus}">
            <a href="${contextPath}/orders" class="filter-form__reset">Сбросить фильтр</a>
        </c:if>
    </form>
</div>
</body>


</html>