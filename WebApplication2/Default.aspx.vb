Imports Microsoft.Reporting.WebForms

Public Class _Default
    Inherits Page

    Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs) Handles Me.Load

    End Sub

    Private Sub BtnVer_Click(sender As Object, e As EventArgs) Handles BtnVer.Click

        Dim dt As New DataTable()
        dt.Columns.Add("foto", GetType(Byte()))

        Dim ruta As String = Server.MapPath("~/Images/img.jpg")
        Dim bytes As Byte() = System.IO.File.ReadAllBytes(ruta)
        dt.Rows.Add(bytes)


        ReportViewer1.ProcessingMode = ProcessingMode.Local
        ReportViewer1.LocalReport.ReportPath = Server.MapPath("~/rpts/Report1.rdlc")

        Dim rds As New ReportDataSource("DataSet1", dt)

        ReportViewer1.LocalReport.DataSources.Clear()
        ReportViewer1.LocalReport.DataSources.Add(rds)
        ReportViewer1.LocalReport.Refresh()


        ScriptManager.RegisterStartupScript(Me, Me.GetType(), "modal", "
        var myModal = new bootstrap.Modal(document.getElementById('modalReporte'));
        myModal.show();
    ", True)

    End Sub
End Class