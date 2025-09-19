--2
select p.Name, p.Price from products p
where p.Price>500

--3
select YEAR(o.OrderDate) as years,SUM(o.TotalAmount) as TotalAmount from Orders o
group by YEAR(o.OrderDate)

--4
select p.CategoryId,sum(o.TotalAmount) as TotalAmount from Orders o
left join Products p on o.ProductId = p.Id
group by p.CategoryId

--5
select p.Name,p.Price from Products p
Order by p.price Desc


--6
select o.CustomerId,count(*) as NumberOfOrders from Orders o
group by o.CustomerId


--7
select p.CategoryId,AVG(p.Price) as AveragePrice from Products p
group by p.CategoryId

--8
select p.Name,c.Name from Products p
left join Categories c on p.CategoryId=c.Id
order by left(p.Name,1),c.Name


--9
select p.CategoryId,sum(o.TotalAmount) as TotalAmount from Orders o
left join Products p on p.Id=o.ProductId
where year(o.OrderDate)=2023
group by p.CategoryId

--10
select year(o.OrderDate) as years,MONTH(o.OrderDate) as months,count(*) as NumberOfOrders from Orders o
group by year(o.OrderDate),MONTH(o.OrderDate)
order by year(o.OrderDate)


--11
select o.CustomerId,SUM(o.TotalAmount) as FinalAmount from Orders o
group by o.CustomerId


--12
select c.Name,Count(*) as EachCategoryOrders from Orders o
left join Products p on o.ProductId=p.Id
left join Categories c on c.Id=p.CategoryId
group by c.Name

--13
select c.Name,COUNT(*) as NumberOfOrders from Orders o
left join Customers c on c.Id=o.CustomerId
group by c.Name
order by COUNT(*) desc

--14
select year(o.OrderDate) as years,count(*) as NumberOfOrders from Orders o
group by year(o.OrderDate)

--15
select p.Name,COUNT(distinct o.CustomerId) as NumberOfBuyers from Orders o
left join Products p on p.Id=o.ProductId
group by p.Name
order by COUNT(distinct o.CustomerId) desc
