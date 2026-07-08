using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.Services;
using System.Data;
using System.Data.SqlClient;
using Newtonsoft.Json;

/// <summary>
/// Summary description for ProductSearch
/// </summary>
[WebService(Namespace = "http://tempuri.org/")]
[WebServiceBinding(ConformsTo = WsiProfiles.BasicProfile1_1)]
// To allow this Web Service to be called from script, using ASP.NET AJAX, uncomment the following line. 
[System.Web.Script.Services.ScriptService]
public class ProductSearch : System.Web.Services.WebService {

    SqlCommand cmd;
    SqlConnection con;
    SqlDataAdapter da;
    DataSet ds;

    void mycon()
    {
        con = new SqlConnection(@"Data Source=(LocalDB)\v11.0;AttachDbFilename=|DataDirectory|\E-comerceDatabase.mdf;Integrated Security=True");
        con.Open();
    }

    public ProductSearch () {

        //Uncomment the following line if using designed components 
        //InitializeComponent(); 
    }

    [WebMethod]
    public string consoleFill(string serchTxt) {

        try
        {
            mycon();
            cmd = new SqlCommand("select ProductName from ProductTBL where ProductName like @value + '%' ", con);
            cmd.Parameters.AddWithValue("@value", serchTxt);
            da = new SqlDataAdapter(cmd);
            ds = new DataSet();
            da.Fill(ds);
            return JsonConvert.SerializeObject(ds.Tables[0]);
        }
        catch (Exception ex)
        {
            return ex.ToString();

        }
        finally
        {
            if (con.State == ConnectionState.Open)
            {
                con.Close();
            }
            con.Dispose();
        }
       
    }
    
}
