<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="WebForm1.aspx.cs" Inherits="CRUD_2.WebForm1" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
    <title>CRUD Alumnos</title>
    <style>
        table { border-collapse: collapse; width: 100%; }
        th, td { padding: 8px; text-align: left; }
        th { background-color: #4CAF50; color: white; }
        tr:nth-child(even) { background-color: #f2f2f2; }
        .button { margin: 2px; }
    </style>
</head>
<body>
    <form id="form1" runat="server">
    <h2>
        <asp:Button ID="Button1" runat="server" OnClick="Button1_Click" Text="IR A MATERIAS" />
        </h2>
        <h2>Gestión de Alumnos</h2>
        <div>
            <asp:SqlDataSource ID="SqlDataSource1" runat="server"
                ConnectionString="<%$ ConnectionStrings:Alumnos_prof_Arcides_practica_6 %>"
                SelectCommand="SELECT * FROM ALUMNO ORDER BY CodigoAlumno"
                InsertCommand="INSERT INTO ALUMNO (PrimerNombre, SegundoNombre, PimerApellido, SegundoApellido, Edad, Direccion) 
                               VALUES (@PrimerNombre, @SegundoNombre, @PimerApellido, @SegundoApellido, @Edad, @Direccion)"
                UpdateCommand="UPDATE ALUMNO SET PrimerNombre=@PrimerNombre, SegundoNombre=@SegundoNombre, 
                               PimerApellido=@PimerApellido, SegundoApellido=@SegundoApellido, 
                               Edad=@Edad, Direccion=@Direccion WHERE CodigoAlumno=@CodigoAlumno"
                DeleteCommand="DELETE FROM ALUMNO WHERE CodigoAlumno=@CodigoAlumno">
                
                <InsertParameters>
                    <asp:Parameter Name="PrimerNombre" Type="String" />
                    <asp:Parameter Name="SegundoNombre" Type="String" />
                    <asp:Parameter Name="PimerApellido" Type="String" />
                    <asp:Parameter Name="SegundoApellido" Type="String" />
                    <asp:Parameter Name="Edad" Type="Int32" />
                    <asp:Parameter Name="Direccion" Type="String" />
                </InsertParameters>
                
                <UpdateParameters>
                    <asp:Parameter Name="PrimerNombre" Type="String" />
                    <asp:Parameter Name="SegundoNombre" Type="String" />
                    <asp:Parameter Name="PimerApellido" Type="String" />
                    <asp:Parameter Name="SegundoApellido" Type="String" />
                    <asp:Parameter Name="Edad" Type="Int32" />
                    <asp:Parameter Name="Direccion" Type="String" />
                    <asp:Parameter Name="CodigoAlumno" Type="Int32" />
                </UpdateParameters>
                
                <DeleteParameters>
                    <asp:Parameter Name="CodigoAlumno" Type="Int32" />
                </DeleteParameters>
            </asp:SqlDataSource>

            <asp:ListView ID="ListView1" runat="server" DataSourceID="SqlDataSource1"
                DataKeyNames="CodigoAlumno" InsertItemPosition="LastItem">
                
                <LayoutTemplate>
                    <table border="1">
                        <thead>
                            <tr>
                                <th>Código</th>
                                <th>Primer Nombre</th>
                                <th>Segundo Nombre</th>
                                <th>Primer Apellido</th>
                                <th>Segundo Apellido</th>
                                <th>Edad</th>
                                <th>Dirección</th>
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
                        <td><%# Eval("CodigoAlumno") %></td>
                        <td><%# Eval("PrimerNombre") %></td>
                        <td><%# Eval("SegundoNombre") %></td>
                        <td><%# Eval("PimerApellido") %></td>
                        <td><%# Eval("SegundoApellido") %></td>
                        <td><%# Eval("Edad") %></td>
                        <td><%# Eval("Direccion") %></td>
                        <td>
                            <asp:Button ID="btnEditar" runat="server" CommandName="Edit" Text="Editar" CssClass="button" />
                            <asp:Button ID="btnEliminar" runat="server" CommandName="Delete" Text="Eliminar" CssClass="button" 
                                OnClientClick="return confirm('¿Eliminar este alumno?');" />
                        </td>
                    </tr>
                </ItemTemplate>

                <EditItemTemplate>
                    <tr>
                        <td><%# Eval("CodigoAlumno") %></td>
                        <td><asp:TextBox ID="txtPrimerNombre" runat="server" Text='<%# Bind("PrimerNombre") %>' /></td>
                        <td><asp:TextBox ID="txtSegundoNombre" runat="server" Text='<%# Bind("SegundoNombre") %>' /></td>
                        <td><asp:TextBox ID="txtPrimerApellido" runat="server" Text='<%# Bind("PimerApellido") %>' /></td>
                        <td><asp:TextBox ID="txtSegundoApellido" runat="server" Text='<%# Bind("SegundoApellido") %>' /></td>
                        <td><asp:TextBox ID="txtEdad" runat="server" Text='<%# Bind("Edad") %>' TextMode="Number" /></td>
                        <td><asp:TextBox ID="txtDireccion" runat="server" Text='<%# Bind("Direccion") %>' /></td>
                        <td>
                            <asp:Button ID="btnActualizar" runat="server" CommandName="Update" Text="Actualizar" />
                            <asp:Button ID="btnCancelar" runat="server" CommandName="Cancel" Text="Cancelar" />
                        </td>
                    </tr>
                </EditItemTemplate>

                <InsertItemTemplate>
                    <tr>
                        <td>Nuevo</td>
                        <td><asp:TextBox ID="txtPrimerNombreInsert" runat="server" Text='<%# Bind("PrimerNombre") %>' /></td>
                        <td><asp:TextBox ID="txtSegundoNombreInsert" runat="server" Text='<%# Bind("SegundoNombre") %>' /></td>
                        <td><asp:TextBox ID="txtPrimerApellidoInsert" runat="server" Text='<%# Bind("PimerApellido") %>' /></td>
                        <td><asp:TextBox ID="txtSegundoApellidoInsert" runat="server" Text='<%# Bind("SegundoApellido") %>' /></td>
                        <td><asp:TextBox ID="txtEdadInsert" runat="server" Text='<%# Bind("Edad") %>' TextMode="Number" /></td>
                        <td><asp:TextBox ID="txtDireccionInsert" runat="server" Text='<%# Bind("Direccion") %>' /></td>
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