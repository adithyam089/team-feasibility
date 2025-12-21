
        <form method="get" action="<@ofbizUrl>CreateSKillMatrix</@ofbizUrl>" style="display:inline-block;">
            <select name="templateId" class="form-control">
                <#list listOfTemplate as key>
                    <option value="${key.templateId}">${key.templateName}</option>
                </#list>
            </select>

            <input type="submit" value="${uiLabelMap.CommonCreate}" class="buttontext create"/>
        </form>