using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class Admin_NewDefault : System.Web.UI.Page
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

    void todayEring()
    {
        //today ernig-----------------

        mycon();

        cmd = new SqlCommand("SELECT ISNULL(SUM(TotalAmount), 0) AS TotalSum FROM OrderTbl WHERE CONVERT(date, EntryDate) = @date", con);

        cmd.Parameters.AddWithValue("@date", DateTime.Now.Date);

        da = new SqlDataAdapter(cmd);
        ds = new DataSet();
        da.Fill(ds);

        if (ds.Tables[0].Rows.Count > 0)
        {
            TodyaEarnig.Text = ds.Tables[0].Rows[0]["TotalSum"].ToString();
        }

        //today order ----------------

        cmd = new SqlCommand("SELECT ISNULL(count(OrderId), 0) AS TodayOrder FROM OrderTbl WHERE CONVERT(date, EntryDate) = @date", con);

        cmd.Parameters.AddWithValue("@date", DateTime.Now.Date);

        da = new SqlDataAdapter(cmd);
        ds = new DataSet();
        da.Fill(ds);

        if (ds.Tables[0].Rows.Count > 0)
        {
            todayOrd.Text = ds.Tables[0].Rows[0]["TodayOrder"].ToString();
        }

        //today user

        cmd = new SqlCommand("SELECT ISNULL(count(UserId), 0) AS TodayUser FROM UserTbl WHERE CONVERT(date, EntryDate) = @date", con);

        cmd.Parameters.AddWithValue("@date", DateTime.Now.Date);

        da = new SqlDataAdapter(cmd);
        ds = new DataSet();
        da.Fill(ds);

        if (ds.Tables[0].Rows.Count > 0)
        {
            Newuser.Text = ds.Tables[0].Rows[0]["TodayUser"].ToString();
        }


        con.Close();

    }

    void monthVisedata()
    {
        mycon();


        //monthVisedata  month ernig

        cmd = new SqlCommand("select ISNULL(sum(TotalAmount), 0) AS monthTotl from OrderTbl where MONTH(EntryDate)=MONTH(GETDATE()) and year(EntryDate)=YEAR(GETDATE())", con);

        da = new SqlDataAdapter(cmd);
        ds = new DataSet();
        da.Fill(ds);

        if (ds.Tables[0].Rows.Count > 0)
        {
            monthViseErnig.Text = ds.Tables[0].Rows[0]["monthTotl"].ToString();
        }


        //monthVisedata month order

        cmd = new SqlCommand("select ISNULL(count(OrderId), 0) AS monthOd from OrderTbl where MONTH(EntryDate)=MONTH(GETDATE()) and year(EntryDate)=YEAR(GETDATE())", con);

        da = new SqlDataAdapter(cmd);
        ds = new DataSet();
        da.Fill(ds);

        if (ds.Tables[0].Rows.Count > 0)
        {
            MonthOrd.Text = ds.Tables[0].Rows[0]["monthOd"].ToString();
        }


        //monthVisedata month new user

        cmd = new SqlCommand("select ISNULL(count(UserId), 0) AS newUser from UserTbl where MONTH(EntryDate)=MONTH(GETDATE()) and year(EntryDate)=YEAR(GETDATE())", con);

        da = new SqlDataAdapter(cmd);
        ds = new DataSet();
        da.Fill(ds);

        if (ds.Tables[0].Rows.Count > 0)
        {
            MonthUser.Text = ds.Tables[0].Rows[0]["newUser"].ToString();
        }

        con.Close();
    }


    void yearWise()
    {
        mycon();

        cmd = new SqlCommand("select ISNULL(sum(TotalAmount), 0) AS Yeartotl from OrderTbl where year(EntryDate)=YEAR(GETDATE())", con);

        da = new SqlDataAdapter(cmd);
        ds = new DataSet();
        da.Fill(ds);

        if (ds.Tables[0].Rows.Count > 0)
        {
            YearErnig.Text = ds.Tables[0].Rows[0]["Yeartotl"].ToString();
        }


        cmd = new SqlCommand("select ISNULL(count(OrderId), 0) AS yearOd from OrderTbl where year(EntryDate)=YEAR(GETDATE())", con);

        da = new SqlDataAdapter(cmd);
        ds = new DataSet();
        da.Fill(ds);

        if (ds.Tables[0].Rows.Count > 0)
        {
            YearOrder.Text = ds.Tables[0].Rows[0]["yearOd"].ToString();
        }


        cmd = new SqlCommand("select ISNULL(count(UserId), 0) AS YearUse from UserTbl where year(EntryDate)=YEAR(GETDATE())", con);

        da = new SqlDataAdapter(cmd);
        ds = new DataSet();
        da.Fill(ds);

        if (ds.Tables[0].Rows.Count > 0)
        {
            yearUser.Text = ds.Tables[0].Rows[0]["YearUse"].ToString();
        }

        con.Close();
    }

    protected void Page_Load(object sender, EventArgs e)
    {
        

        todayEring();

        monthVisedata();

        yearWise();

    }
}