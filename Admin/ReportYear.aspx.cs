using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class Admin_ReportYear : System.Web.UI.Page
{

    SqlConnection con;
    SqlCommand cmd;
    SqlDataAdapter da;
    DataSet ds;

    void mycon()
    {


        con = new SqlConnection(@"Data Source=(LocalDB)\v11.0;AttachDbFilename=|DataDirectory|E-comerceDatabase.mdf;Integrated Security=True");
        con.Open();

    }



    void FillGrid()
{
    mycon();

    string fy = DropDownYear.SelectedItem.Text;  
    string[] parts = fy.Split('-');

    int startYear = Convert.ToInt32(parts[0]);
    int endYear = Convert.ToInt32(parts[1]);

    DateTime startDate = new DateTime(startYear, 4, 1);  
    DateTime endDate = new DateTime(endYear, 3, 31);      

    cmd = new SqlCommand("SELECT * FROM OrderTbl WHERE EntryDate BETWEEN @start AND @end", con);

    cmd.Parameters.AddWithValue("@start", startDate);
    cmd.Parameters.AddWithValue("@end", endDate);

    da = new SqlDataAdapter(cmd);
    ds = new DataSet();
    da.Fill(ds);

    AreaGridView.DataSource = ds;
    AreaGridView.DataBind();

    con.Close();
}


    protected void Page_Load(object sender, EventArgs e)
    {

        Int32 Year = System.DateTime.Now.Year;
        Int32 Month = System.DateTime.Now.Month;

        int CurentYear = Month > 3 ? Year + 1 : Year;
        int NeaxtYear = Month > 3 ? Year : Year - 1;

        int startYear = 0;
        int privYear = 0;
        if (CurentYear > NeaxtYear)
        {
            startYear = NeaxtYear + 1;
            privYear = CurentYear + 1;
        }
        else
        {
            startYear = NeaxtYear - 1;
            privYear = CurentYear - 1;
        }

        for (int i = 2020; i <= System.DateTime.Now.Year; i++)
        {
            startYear = startYear - 1;
            privYear = privYear - 1;

            DropDownYear.Items.Add(startYear.ToString() + "-" + (privYear).ToString());
        }




    }
    protected void Button1_Click(object sender, EventArgs e)
    {

        FillGrid();

    }
}