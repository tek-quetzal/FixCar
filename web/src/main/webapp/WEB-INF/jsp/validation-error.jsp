
<c:if test="${not empty error}">
    <div class="validation-error">
        <input type="checkbox" id="close-error" class="validation-error-switch">
        <h1 class="validation-error__title">Ошибка</h1>
        <p class="validation-error__text"><c:out value="${error}"/></p>
        <label for="close-error" class="validation-error__close">×</label>
    </div>
</c:if>
