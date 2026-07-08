using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;

public partial class ecomclient_profile : System.Web.UI.Page
{

    SqlConnection con;
    SqlCommand cmd;
    SqlDataAdapter da;
    DataSet ds;
    DataTable dt;

    void mycon()
    {
        con = new SqlConnection(@"Data Source=(LocalDB)\v11.0;AttachDbFilename=|DataDirectory|\E-comerceDatabase.mdf;Integrated Security=True");
        con.Open();
    }

   
    void orderFill()
    {
        mycon();

        cmd = new SqlCommand("Select * from OrderTbl where UserId=@uid ",con);
        cmd.Parameters.AddWithValue("@uid", Session["User"]);
        da = new SqlDataAdapter(cmd);
        ds = new DataSet();
        da.Fill(ds);
        OrderFillReperer.DataSource = ds;
        OrderFillReperer.DataBind();

        con.Close();
    }

    void inoviceFill()
    {
        mycon();

        cmd = new SqlCommand("select proTbl.ProductName,proTbl.ProductPrice,Odtail.Quantity,Odtail.Total,odTbl.BillNo,ShipTbl.Name,ShipTbl.Pincode,ShipTbl.AltimateMobile,ShipTbl.Adress from ProductTBL as proTbl join OrderDetailTbl as Odtail on proTbl.ProductId=Odtail.ProductId join OrderTbl as odTbl on odTbl.OrderId=Odtail.OrderId join ShippingTbl as ShipTbl on ShipTbl.UserId=odTbl.UserId where odTbl.UserId=@uid ", con);

        cmd.Parameters.AddWithValue("@uid", Session["User"]);
        da = new SqlDataAdapter(cmd);
        dt = new DataTable ();
        da.Fill(dt);
        orderItem.DataSource = dt;
        orderItem.DataBind();

        if (dt.Rows.Count > 0)
        {
            int subTotal = 0;
            bilNo.Text = dt.Rows[0]["BillNo"].ToString();

           
            Name.Text = dt.Rows[0]["Name"].ToString();
            Pincode.Text = dt.Rows[0]["Pincode"].ToString();
            Mobile.Text = dt.Rows[0]["AltimateMobile"].ToString();
            Adress.Text = dt.Rows[0]["Adress"].ToString();

            for (int i = 0; i < dt.Rows.Count; i++)
            {
                subTotal += Convert.ToInt32(dt.Rows[i]["Total"].ToString());

                
            }
            SubTotal.Text = subTotal.ToString();
            PyTotal.Text = subTotal.ToString();

            //ProductName.Text = dt.Rows[0]["ProductName"].ToString();
            //ProductPrice.Text = dt.Rows[0]["ProductPrice"].ToString();
            //Quantity.Text = dt.Rows[0]["Quantity"].ToString();
            //Total.Text = dt.Rows[0]["Total"].ToString();

        }

        con.Close();
    }

    protected void Page_Load(object sender, EventArgs e)
    {
        if (Session["User"]!=null)
        {
            orderFill();
            inoviceFill();
           
        }
    }
}