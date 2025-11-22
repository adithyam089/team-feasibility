
        <#assign months = {
            "1":"Jan",
            "2":"Feb",
            "3":"Mar",
            "4":"Apr",
            "5":"May",
            "6":"Jun",
            "7":"Jul",
            "8":"Aug",
            "9":"Sep",
            "10":"Oct",
            "11":"Nov",
            "12":"Dec"
        } />

        <form method="get" action="<@ofbizUrl>createMRMMinutes</@ofbizUrl>" style="display:inline-block;">
            <select name="startMonth" class="form-control">
                <#list months?keys as key>
                    <option value="${key}">${months[key]}</option>
                </#list>
            </select>

            <input type="submit" value="${uiLabelMap.CommonCreate}" class="buttontext create"/>
        </form>