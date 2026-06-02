<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="MATERIAS.aspx.cs" Inherits="CRUD_2.MATERIAS" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
    <title>Gestión de Materias</title>
    <style>
        table { border-collapse: collapse; width: 100%; }
        th, td { padding: 8px; text-align: left; }
        th { background-color: #2196F3; color: white; }
        tr:nth-child(even) { background-color: #f2f2f2; }
        .button { margin: 2px; }
    </style>
</head>
<body>
    <form id="form1" runat="server">
    <h2>
        <asp:Button ID="Button2" runat="server" OnClick="Button2_Click" Text="IR A ALUMNOS" />
        </h2>
        <h2>Gestión de Materias</h2>
        <div>
            <asp:SqlDataSource ID="SqlDataSource1" runat="server"
                ConnectionString="<%$ ConnectionStrings:Alumnos_prof_Arcides_practica_6 %>"
                SelectCommand="SELECT * FROM Materia ORDER BY CodigoMateria"
                InsertCommand="INSERT INTO Materia (NombreMateria, UV, Prerequisitos)
                               VALUES (@NombreMateria, @UV, @Prerequisitos)"
                UpdateCommand="UPDATE Materia SET NombreMateria=@NombreMateria, UV=@UV, 
                               Prerequisitos=@Prerequisitos WHERE CodigoMateria=@CodigoMateria"
                DeleteCommand="DELETE FROM Materia WHERE CodigoMateria=@CodigoMateria">
                
                <InsertParameters>
                    <asp:Parameter Name="NombreMateria" Type="String" />
                    <asp:Parameter Name="UV" Type="Int32" />
                    <asp:Parameter Name="Prerequisitos" Type="String" />
                </InsertParameters>
                
                <UpdateParameters>
                    <asp:Parameter Name="NombreMateria" Type="String" />
                    <asp:Parameter Name="UV" Type="Int32" />
                    <asp:Parameter Name="Prerequisitos" Type="String" />
                    <asp:Parameter Name="CodigoMateria" Type="Int32" />
                </UpdateParameters>
                
                <DeleteParameters>
                    <asp:Parameter Name="CodigoMateria" Type="Int32" />
                </DeleteParameters>
            </asp:SqlDataSource>

            <asp:ListView ID="ListView1" runat="server" DataSourceID="SqlDataSource1"
                DataKeyNames="CodigoMateria" InsertItemPosition="LastItem">
                
                <LayoutTemplate>
                    <table border="1">
                        <thead>
                            <tr>
                                <th>Código</th>
                                <th>Materia</th>
                                <th>UV</th>
                                <th>Prerequisitos</th>
                                <th>Acciones</th>
                            </tr>
                        </thead>
                        <tbody>
                            <tr runat="server" id="itemPlaceholder" />
                        </tbody>
                    </table>
                </LayoutTemplate>

                <ItemTemplate>
                    <tr>
                        <td><%# Eval("CodigoMateria") %></td>
                        <td><%# Eval("NombreMateria") %></td>
                        <td><%# Eval("UV") %></td>
                        <td><%# Eval("Prerequisitos") %></td>
                        <td>
                            <asp:Button ID="btnEditar" runat="server" CommandName="Edit" Text="Editar" CssClass="button" />
                            <asp:Button ID="btnEliminar" runat="server" CommandName="Delete" Text="Eliminar" CssClass="button" 
                                OnClientClick="return confirm('¿Eliminar esta materia?');" />
                        </td>
                    </tr>
                </ItemTemplate>

                <EditItemTemplate>
                    <tr>
                        <td><%# Eval("CodigoMateria") %></td>
                        <td><asp:TextBox ID="txtNombreMateria" runat="server" Text='<%# Bind("NombreMateria") %>' /></td>
                        <td><asp:TextBox ID="txtUV" runat="server" Text='<%# Bind("UV") %>' TextMode="Number" /></td>
                        <td><asp:TextBox ID="txtPrerequisitos" runat="server" Text='<%# Bind("Prerequisitos") %>' /></td>
                        <td>
                            <asp:Button ID="btnActualizar" runat="server" CommandName="Update" Text="Actualizar" />
                            <asp:Button ID="btnCancelar" runat="server" CommandName="Cancel" Text="Cancelar" />
                        </td>
                    </tr>
                </EditItemTemplate>

                <InsertItemTemplate>
                    <tr>
                        <td>Nuevo</td>
                        <td><asp:TextBox ID="txtNombreMateriaInsert" runat="server" Text='<%# Bind("NombreMateria") %>' /></td>
                        <td><asp:TextBox ID="txtUVInsert" runat="server" Text='<%# Bind("UV") %>' TextMode="Number" /></td>
                        <td><asp:TextBox ID="txtPrerequisitosInsert" runat="server" Text='<%# Bind("Prerequisitos") %>' /></td>
                        <td>
                            <asp:Button ID="btnInsertar" runat="server" CommandName="Insert" Text="Insertar" />
                            <asp:Button ID="btnCancelarInsert" runat="server" CommandName="Cancel" Text="Cancelar" />
                        </td>
                    </tr>
                </InsertItemTemplate>

                <EmptyDataTemplate>
                    <table border="1">
                        <tr>
                            <td>No hay datos registrados</td>
                        </tr>
                    </table>
                </EmptyDataTemplate>

            </asp:ListView>
        </div>
    </form>
</body>
</html>