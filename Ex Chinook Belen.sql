--- EXERCICIO 1
select * from customers where City like '%on' or '%as'


--- EXERCICIO 2
SELECT Total, Total * 0.10 + Total AS 'Total actualizado'
FROM invoices;

--- EXERCICIO 3
CREATE TABLE artista_album AS
SELECT
artists.ArtistId,
artists.Name,
albums.AlbumId,
albums.Title
FROM
artists
JOIN
albums ON artists.ArtistId = albums.ArtistId; 
--- ejercicio 3 Isra
select ar. Name,al.Title from artists ar,albums al where ar.ArtistId = al.ArtistId

--- EXERCICIO 4
SELECT tracks.Name AS Cancion,
       artists.Name AS Artista,
       playlists.Name AS Playlist
FROM tracks
JOIN albums ON tracks.AlbumId = albums.AlbumId
JOIN artists ON albums.ArtistId = artists.ArtistId
JOIN playlist_track ON tracks.TrackId = playlist_track.TrackId
JOIN playlists ON playlist_track.PlaylistId = playlists.PlaylistId;


--- EXERCICIO 5
select InvoiceId from invoices where BillingCity = 'London'

--- EXERCICIO 6
SELECT
tracks.TrackId,
invoice_items.TrackId AS InvoiceTrackId,
invoices.InvoiceId,
customers.CustomerId
FROM
playlist_track
JOIN
tracks ON playlist_track.TrackId = tracks.TrackId
JOIN
invoice_items ON tracks.TrackId = invoice_items.TrackId
JOIN
invoices ON invoice_items.InvoiceId = invoices.InvoiceId
JOIN
customers ON invoices.CustomerId = customers.CustomerId;
-- ejercicio 6 Isra 
select * from
(select * from customers cus inner join invoices inv on cus.CustomerId = inv.CustomerId
inner join invoice_items inv_it on inv. InvoiceId = inv_it.InvoiceId
inner join tracks tr on tr.TrackId = inv_it.TrackId
inner join playlist_track pt on pt.TrackId = tr.TrackId
group by (tr.Name))
where FirstName = 'Lucas'

--- EXERCICIO 7
select sum(Total)
from invoices
where BillingCity = 'London';

--- EXERCICIIO 8
select count(AlbumId)
from albums;


--- EXERCICIO 9
SELECT Country,
COUNT(*) AS 'NumeroClientes'
FROM customers
GROUP BY Country order by country asc;*/

--- EXERCICIO 10
SELECT Country,
COUNT(*) AS 'NumeroClientes'
FROM customers
GROUP BY Country HAVING COUNT(*) > 3
ORDER BY country asc

-- EXERCICIO 11
SELECT
tracks.Composer,
tracks.Name,
tracks.MediaTypeId,
media_types.Name AS 'TipoMedia'
FROM media_types
JOIN tracks ON media_types.MediaTypeId = tracks.MediaTypeId
WHERE Composer = 'AC/DC'

--- EXERCICIO 12
SELECT CustomerId, Total
FROM invoices
WHERE Total = (SELECT MAX(Total) FROM invoices);

--- EXERCICIO 13
SELECT
CustomerId,
sum(Total)
FROM invoices
GROUP BY CustomerId

--- EXERCICIO 14
SELECT
City,
count(EmployeeId) AS CantidadEmpleados
FROM employees
GROUP BY City

--- EXERCICIO 15
SELECT
artists.ArtistId,
artists.Name,
albums.Title
FROM artists
JOIN albums ON albums.ArtistId = artists.ArtistId
ORDER BY albums.Title

--- EXERCICIO 16
SELECT
invoices.CustomerId,
customers.FirstName,
customers.LastName,
ROUND(avg(invoices.Total), 2) AS MediaFacturas
FROM customers
JOIN invoices ON customers.CustomerId = invoices.CustomerId
GROUP BY invoices.CustomerId
