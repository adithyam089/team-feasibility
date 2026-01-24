import org.apache.poi.xssf.usermodel.XSSFWorkbook
import org.apache.poi.ss.usermodel.CellType
import java.nio.ByteBuffer
import org.apache.ofbiz.service.ServiceUtil;
import org.apache.ofbiz.base.util.UtilValidate
import java.io.ByteArrayInputStream
import org.apache.poi.ss.usermodel.WorkbookFactory
import org.apache.poi.ss.usermodel.Cell
import org.apache.poi.ss.usermodel.Row
import org.apache.poi.ss.usermodel.CellType
import org.apache.poi.ss.usermodel.DateUtil
import org.apache.poi.ss.usermodel.FormulaEvaluator
import org.apache.poi.ss.util.NumberToTextConverter

def uploadExcelAndPrint() {
    final module = "import.groovy"
    try{
    Map<String, Object> result = ServiceUtil.returnSuccess();
        def uploadedFile = parameters.uploadFile
        logInfo("It is get" + uploadedFile)
        uploadedFile.rewind()

        def bytes = new byte[uploadedFile.remaining()]
        uploadedFile.get(bytes)

        def workbook = new XSSFWorkbook(new ByteArrayInputStream(bytes))
        def sheet = workbook.getSheetAt(0)
      
    List<String> headers = ["productId","internalName","productTypeId","quantityUomId","productName","partDescription"]
    permUserLogin = from("UserLogin").where("userLoginId", "system").queryOne();
   List availableList=[]
    List<Map> dataList = []

  
    for (int i = 1; i <= sheet.getLastRowNum(); i++) {
        Row row = sheet.getRow(i)
        if (row == null) break

        Map rowMap = [:]
        headers.eachWithIndex { header, index ->
            def cell = row.getCell(index)
            def value = ""

            if (cell != null) {
                switch (cell.getCellType()) {
                    case CellType.STRING:
                        value = cell.getStringCellValue()
                        break
                    case CellType.NUMERIC:
                        if (DateUtil.isCellDateFormatted(cell)) {
                            value = cell.getDateCellValue().toString()
                        } else {
                            value = NumberToTextConverter.toText(cell.getNumericCellValue())
                        }
                        break
                    case CellType.BOOLEAN:
                        value = cell.getBooleanCellValue().toString()
                        break
                    case CellType.FORMULA:
                        FormulaEvaluator evaluator = workbook.getCreationHelper().createFormulaEvaluator()
                        def evaluated = evaluator.evaluate(cell)
                        switch (evaluated.getCellType()) {
                            case CellType.NUMERIC:
                                value = NumberToTextConverter.toText(evaluated.getNumberValue())
                                break
                            case CellType.STRING:
                                value = evaluated.getStringValue()
                                break
                            case CellType.BOOLEAN:
                                value = evaluated.getBooleanValue().toString()
                                break
                            default:
                                value = "?"
                        }
                        break
                    default:
                        value = ""
                }
            }

            rowMap[header] = value
            if (rowMap.productTypeId) {
    def productType = from("ProductType")
            .where("description", rowMap.productTypeId)
            .queryFirst()
    logInfo("tested" + productType)
    if (productType) {
        rowMap.productTypeId = productType.productTypeId
    } else {
        logWarning("No ProductType found for description: ${rowMap.productTypeId}")
        rowMap.productTypeId = "FINISHED_GOOD"
    }
}

def typeMapQuantity = [
        "Each": "OTH_ea"
]

if (typeMapQuantity.containsKey(rowMap.quantityUomId)) {
    rowMap.quantityUomId = typeMapQuantity[rowMap.quantityUomId]
}else{
    rowMap.quantityUomId = "OTH_ea"
}
        }
        if(rowMap.productId){
        logInfo("product list " + rowMap)
         product=from('Product').where('internalName',rowMap.internalName).queryOne()
        if(product){
             logInfo("Available product +${product}")
            availableList.add(rowMap.internalName)
            logInfo("It are create from available list")
        }
        else{
            rowMap["userLogin"] = permUserLogin
             newEntity = makeValue("Product", rowMap)
            if (!newEntity.productId) {
                newEntity.productId = delegator.getNextSeqId("Product")
            } else {
                String errorMessage = UtilValidate.checkValidDatabaseId(newEntity.productId)
                if (errorMessage) {
                    return error(errorMessage)
                }
                 dummyProduct = from("Product").where(parameters).queryOne()
                if (dummyProduct) {
                    return error(UtilProperties.getMessage("CommonErrorUiLabels", "CommonErrorDuplicateKey", parameters.locale))
                }
            }
        newEntity.create()
        dataList.add(rowMap)
        logInfo("Created productId: $rowMap")
        }
        }
    }

    dataList.each { row ->
                logInfo("Row map: ${row}")
            
            }
    result.availableProduct = availableList
    result.put("successMessage", "Excel Data Import successfully ${dataList.size()}")
    return result
        
       
        
    }
    catch (Exception e) {
        logError(e, "Error in uploadExcelAndPrint service")
    }
}
