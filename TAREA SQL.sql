SELECT Pe.Cliente,
       P.Nombre AS Producto,
       Pe.Cantidad,
       (Pe.Cantidad * P.Precio) AS Total,
       D.Estado
FROM Pedido Pe
JOIN Producto P ON Pe.IdProducto = P.IdProducto
JOIN Despacho D ON Pe.IdPedido = D.IdPedido;