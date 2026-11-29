
<c:if test="${not empty error}">
    <div class="validation-error">
        <input type="checkbox" id="close-error" class="error-switch">
        <div class="error-banner">
            <h1 class="error-banner__title">Ошибка</h1>
            <p class="error-banner__text"><c:out value="${error}"/></p>
            <label for="close-error" class="error-banner__btn">Закрыть
            </label>
        </div>
    </div>
</c:if>
