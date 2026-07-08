using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;
public partial class ecomclient_OrdetSummery : System.Web.UI.Page
{

    SqlConnection con;
    SqlCommand cmd;
    SqlDataAdapter da;
    DataTable dt;

    void mycon()
    {
        con = new SqlConnection(@"Data Source=(LocalDB)\v11.0;AttachDbFilename=|DataDirectory|\E-comerceDatabase.mdf;Integrated Security=True");
        con.Open();
    }

    void filldata()
    {
        if (Session["User"] != null)
        {
            mycon();
          
            cmd = new SqlCommand("SELECT pro.ProImg,pro.ProductName,pro.ProductPrice,SUM(cart.Qty) AS TotalQty,SUM(cart.Qty*pro.ProductPrice) as TotalAmount,cart.ProductId FROM ProductTBL AS pro JOIN CartTbl AS cart ON pro.ProductId = cart.ProductId WHERE cart.UserId =@uid GROUP BY pro.ProductId, pro.ProductName,pro.ProImg,pro.ProductPrice,cart.ProductId", con);
            cmd.Parameters.AddWithValue("@uid", Session["User"]);
            da = new SqlDataAdapter(cmd);
            dt = new DataTable();
            da.Fill(dt);
            orderSummery.DataSource = dt;
            orderSummery.DataBind();

            if (dt.Rows.Count > 0)
            {
                int totl=0;

                for (int i = 0; i < dt.Rows.Count; i++)
                {
                    totl+=Convert.ToInt32(dt.Rows[i]["TotalAmount"].ToString());
                }
                Label1.Text = totl.ToString();

                if (totl>500)
                {
                    grandTotal.Text = Convert.ToString(totl - 50);
                    
                }
                else
                {
                    grandTotal.Text = totl.ToString();

                }

            }

            con.Close();
        }
    }

    protected void Page_Load(object sender, EventArgs e)
    {
        filldata();
    }
}