function fill() {
    var value = $("#searchInput").val();
   
    $.ajax({
        method: "POST",
        url: "/ecomclient/ProductSearch.asmx/consoleFill",
        data: JSON.stringify({ serchTxt: value }),
        contentType: "application/json; charset=utf-8",
        dataType: "json",

        success: function (response) {
            
           
            var JsonData = JSON.parse(response.d).map(obj => obj.ProductName);

            //console.log(JsonData);
            console.log(JSON.parse(response.d));

            $("#searchInput").autocomplete({
                source: JsonData,
                minLength: 1
            });
           
 
        },

        error: function (err) {
            console.log("Error:", err);
        }
    });
}
