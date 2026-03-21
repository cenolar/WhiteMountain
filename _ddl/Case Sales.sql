;with ctxSales
as
(
select h.InvoiceNo,
		d.InvHLineNo,
		d.OrderNo,
		d.OrderLineNo,
		s.Style1,
		s.Style2,
		s.StyleColor,
		s.Description,
		h.FiscalYearNo,
		h.FiscalYearPeriod,
		h.OrderCategoryCode,
		h.ARTypeCode,
		h.CustomerNo,
		h.WhrseNo,
		h.SeasonNo,
		h.DivisionNo,
		h.ShipToNo,
		h.CarrierNo,
		h.OrderTypeCode,
		h.SalesmanCode,
		h.SalesmanCode2,
		h.ReasonCode,
		h.IHHCustPONo,
		h.CreationDate,
		h.IHHOrgReqShipDte,
		h.IHHInvoiceDate,
		h.IHHShippingDate,
		h.IHHDatingDate,
		s.SizeCode,
		d.IHDStatusCode,
		s.SellingPackQty,
		d.IHDOrderedQtyTotal,
		d.IHDShippedQtyTotal,
		d.IHDSuggRetail,
		d.IHDSellingPrice,
		d.IHDOrigDolGross,
		d.IHDOrigDolNet,
		d.SizePackCode,
		sz.Size_Desc01,
		sz.Size_Desc02,
		sz.Size_Desc03,
		sz.Size_Desc04,
		sz.Size_Desc05,
		sz.Size_Desc06,
		sz.Size_Desc07,
		sz.Size_Desc08,
		sz.Size_Desc09,
		sz.Size_Desc10,
		sz.Size_Desc11,
		sz.Size_Desc12,
		sz.Size_Desc13,
		sz.Size_Desc14,
		sz.Size_Desc15,
		d.IHD_Shipped_Qty01 UnitQtyShipped1,
		d.IHD_Shipped_Qty02 UnitQtyShipped2,
		d.IHD_Shipped_Qty03 UnitQtyShipped3,
		d.IHD_Shipped_Qty04 UnitQtyShipped4,
		d.IHD_Shipped_Qty05 UnitQtyShipped5,
		d.IHD_Shipped_Qty06 UnitQtyShipped6,
		d.IHD_Shipped_Qty07 UnitQtyShipped7,
		d.IHD_Shipped_Qty08 UnitQtyShipped8,
		d.IHD_Shipped_Qty09 UnitQtyShipped9,
		d.IHD_Shipped_Qty10 UnitQtyShipped10,
		d.IHD_Shipped_Qty11 UnitQtyShipped11,
		d.IHD_Shipped_Qty12 UnitQtyShipped12,
		d.IHD_Shipped_Qty13 UnitQtyShipped13,
		d.IHD_Shipped_Qty14 UnitQtyShipped14,
		d.IHD_Shipped_Qty15 UnitQtyShipped15,
		case sp.Size_Pack01 when 0 then 0 else d.IHD_Shipped_Qty01/sp.Size_Pack01 end CaseQtyShipped1,
		case sp.Size_Pack02 when 0 then 0 else d.IHD_Shipped_Qty02/sp.Size_Pack02 end CaseQtyShipped2,
		case sp.Size_Pack03 when 0 then 0 else d.IHD_Shipped_Qty03/sp.Size_Pack03 end CaseQtyShipped3,
		case sp.Size_Pack04 when 0 then 0 else d.IHD_Shipped_Qty04/sp.Size_Pack04 end CaseQtyShipped4,
		case sp.Size_Pack05 when 0 then 0 else d.IHD_Shipped_Qty05/sp.Size_Pack05 end CaseQtyShipped5,
		case sp.Size_Pack06 when 0 then 0 else d.IHD_Shipped_Qty06/sp.Size_Pack06 end CaseQtyShipped6,
		case sp.Size_Pack07 when 0 then 0 else d.IHD_Shipped_Qty07/sp.Size_Pack07 end CaseQtyShipped7,
		case sp.Size_Pack08 when 0 then 0 else d.IHD_Shipped_Qty08/sp.Size_Pack08 end CaseQtyShipped8,
		case sp.Size_Pack09 when 0 then 0 else d.IHD_Shipped_Qty09/sp.Size_Pack09 end CaseQtyShipped9,
		case sp.Size_Pack10 when 0 then 0 else d.IHD_Shipped_Qty10/sp.Size_Pack10 end CaseQtyShipped10,
		case sp.Size_Pack11 when 0 then 0 else d.IHD_Shipped_Qty11/sp.Size_Pack11 end CaseQtyShipped11,
		case sp.Size_Pack12 when 0 then 0 else d.IHD_Shipped_Qty12/sp.Size_Pack12 end CaseQtyShipped12,
		case sp.Size_Pack13 when 0 then 0 else d.IHD_Shipped_Qty13/sp.Size_Pack13 end CaseQtyShipped13,
		case sp.Size_Pack14 when 0 then 0 else d.IHD_Shipped_Qty14/sp.Size_Pack14 end CaseQtyShipped14,
		case sp.Size_Pack15 when 0 then 0 else d.IHD_Shipped_Qty15/sp.Size_Pack15 end CaseQtyShipped15,
		d.IHD_Ordered_Qty01 UnitQtyOrdered1,
		d.IHD_Ordered_Qty02 UnitQtyOrdered2,
		d.IHD_Ordered_Qty03 UnitQtyOrdered3,
		d.IHD_Ordered_Qty04 UnitQtyOrdered4,
		d.IHD_Ordered_Qty05 UnitQtyOrdered5,
		d.IHD_Ordered_Qty06 UnitQtyOrdered6,
		d.IHD_Ordered_Qty07 UnitQtyOrdered7,
		d.IHD_Ordered_Qty08 UnitQtyOrdered8,
		d.IHD_Ordered_Qty09 UnitQtyOrdered9,
		d.IHD_Ordered_Qty10 UnitQtyOrdered10,
		d.IHD_Ordered_Qty11 UnitQtyOrdered11,
		d.IHD_Ordered_Qty12 UnitQtyOrdered12,
		d.IHD_Ordered_Qty13 UnitQtyOrdered13,
		d.IHD_Ordered_Qty14 UnitQtyOrdered14,
		d.IHD_Ordered_Qty15 UnitQtyOrdered15,
		case sp.Size_Pack01 when 0 then 0 else d.IHD_Ordered_Qty01/sp.Size_Pack01 end CaseQtyOrdered1,
		case sp.Size_Pack02 when 0 then 0 else d.IHD_Ordered_Qty02/sp.Size_Pack02 end CaseQtyOrdered2,
		case sp.Size_Pack03 when 0 then 0 else d.IHD_Ordered_Qty03/sp.Size_Pack03 end CaseQtyOrdered3,
		case sp.Size_Pack04 when 0 then 0 else d.IHD_Ordered_Qty04/sp.Size_Pack04 end CaseQtyOrdered4,
		case sp.Size_Pack05 when 0 then 0 else d.IHD_Ordered_Qty05/sp.Size_Pack05 end CaseQtyOrdered5,
		case sp.Size_Pack06 when 0 then 0 else d.IHD_Ordered_Qty06/sp.Size_Pack06 end CaseQtyOrdered6,
		case sp.Size_Pack07 when 0 then 0 else d.IHD_Ordered_Qty07/sp.Size_Pack07 end CaseQtyOrdered7,
		case sp.Size_Pack08 when 0 then 0 else d.IHD_Ordered_Qty08/sp.Size_Pack08 end CaseQtyOrdered8,
		case sp.Size_Pack09 when 0 then 0 else d.IHD_Ordered_Qty09/sp.Size_Pack09 end CaseQtyOrdered9,
		case sp.Size_Pack10 when 0 then 0 else d.IHD_Ordered_Qty10/sp.Size_Pack10 end CaseQtyOrdered10,
		case sp.Size_Pack11 when 0 then 0 else d.IHD_Ordered_Qty11/sp.Size_Pack11 end CaseQtyOrdered11,
		case sp.Size_Pack12 when 0 then 0 else d.IHD_Ordered_Qty12/sp.Size_Pack12 end CaseQtyOrdered12,
		case sp.Size_Pack13 when 0 then 0 else d.IHD_Ordered_Qty13/sp.Size_Pack13 end CaseQtyOrdered13,
		case sp.Size_Pack14 when 0 then 0 else d.IHD_Ordered_Qty14/sp.Size_Pack14 end CaseQtyOrdered14,
		case sp.Size_Pack15 when 0 then 0 else d.IHD_Ordered_Qty15/sp.Size_Pack15 end CaseQtyOrdered15,
		d.IHD_BO_Qty01 UnitQtyBO1,
		d.IHD_BO_Qty02 UnitQtyBO2,
		d.IHD_BO_Qty03 UnitQtyBO3,
		d.IHD_BO_Qty04 UnitQtyBO4,
		d.IHD_BO_Qty05 UnitQtyBO5,
		d.IHD_BO_Qty06 UnitQtyBO6,
		d.IHD_BO_Qty07 UnitQtyBO7,
		d.IHD_BO_Qty08 UnitQtyBO8,
		d.IHD_BO_Qty09 UnitQtyBO9,
		d.IHD_BO_Qty10 UnitQtyBO10,
		d.IHD_BO_Qty11 UnitQtyBO11,
		d.IHD_BO_Qty12 UnitQtyBO12,
		d.IHD_BO_Qty13 UnitQtyBO13,
		d.IHD_BO_Qty14 UnitQtyBO14,
		d.IHD_BO_Qty15 UnitQtyBO15,
		case sp.Size_Pack01 when 0 then 0 else d.IHD_BO_Qty01/sp.Size_Pack01 end CaseQtyBO1,
		case sp.Size_Pack02 when 0 then 0 else d.IHD_BO_Qty02/sp.Size_Pack02 end CaseQtyBO2,
		case sp.Size_Pack03 when 0 then 0 else d.IHD_BO_Qty03/sp.Size_Pack03 end CaseQtyBO3,
		case sp.Size_Pack04 when 0 then 0 else d.IHD_BO_Qty04/sp.Size_Pack04 end CaseQtyBO4,
		case sp.Size_Pack05 when 0 then 0 else d.IHD_BO_Qty05/sp.Size_Pack05 end CaseQtyBO5,
		case sp.Size_Pack06 when 0 then 0 else d.IHD_BO_Qty06/sp.Size_Pack06 end CaseQtyBO6,
		case sp.Size_Pack07 when 0 then 0 else d.IHD_BO_Qty07/sp.Size_Pack07 end CaseQtyBO7,
		case sp.Size_Pack08 when 0 then 0 else d.IHD_BO_Qty08/sp.Size_Pack08 end CaseQtyBO8,
		case sp.Size_Pack09 when 0 then 0 else d.IHD_BO_Qty09/sp.Size_Pack09 end CaseQtyBO9,
		case sp.Size_Pack10 when 0 then 0 else d.IHD_BO_Qty10/sp.Size_Pack10 end CaseQtyBO10,
		case sp.Size_Pack11 when 0 then 0 else d.IHD_BO_Qty11/sp.Size_Pack11 end CaseQtyBO11,
		case sp.Size_Pack12 when 0 then 0 else d.IHD_BO_Qty12/sp.Size_Pack12 end CaseQtyBO12,
		case sp.Size_Pack13 when 0 then 0 else d.IHD_BO_Qty13/sp.Size_Pack13 end CaseQtyBO13,
		case sp.Size_Pack14 when 0 then 0 else d.IHD_BO_Qty14/sp.Size_Pack14 end CaseQtyBO14,
		case sp.Size_Pack15 when 0 then 0 else d.IHD_BO_Qty15/sp.Size_Pack15 end CaseQtyBO15
from	StgInvoiceHeader h,
		StgInvoiceDetail d,
		DimStyles s,
		DimSizes sz,
		DimSizePacks sp
where	h.InvoiceNo = d.InvoiceNo
and		d.Style1 = s.Style1
and		d.Style2 = s.Style2
and		d.StyleColor = s.StyleColor
and		sp.SizePackCode = d.SizePackCode
and		sz.SizeCode = sp.SizeCode
and		d.SizePackCode <> ''
)
,ctxSummary
as
(
select InvoiceNo,
		InvHLineNo,
		OrderNo,
		OrderLineNo,
		Style1,
		Style2,
		StyleColor,
		[Description] StyleDescription,
		FiscalYearNo,
		FiscalYearPeriod,
		OrderCategoryCode,
		ARTypeCode,
		CustomerNo,
		WhrseNo WarehouseNo,
		SeasonNo,
		DivisionNo,
		ShipToNo,
		CarrierNo,
		OrderTypeCode,
		SalesmanCode,
		SalesmanCode2,
		ReasonCode,
		IHHCustPONo CustomerPONo,
		CreationDate,
		IHHOrgReqShipDte OriginalRequestedShipDate,
		IHHInvoiceDate InvoiceDate,
		IHHShippingDate ShippingDate,
		IHHDatingDate DatingDate,
		SizeCode,
		IHDStatusCode StatusCode,
		SellingPackQty,
		IHDOrderedQtyTotal OrderedQtyTotal,
		IHDShippedQtyTotal ShippedQtyTOtal,
		IHDSuggRetail SggestedRetailPrice,
		IHDSellingPrice SellingPrice,
		IHDOrigDolGross OriginalGrossAmount,
		IHDOrigDolNet OriginalNetAmount,
		case SizeDescription
			when 'Size_Desc01' then UnitQtyShipped1
			when 'Size_Desc02' then UnitQtyShipped2
			when 'Size_Desc03' then UnitQtyShipped3
			when 'Size_Desc04' then UnitQtyShipped4
			when 'Size_Desc05' then UnitQtyShipped5
			when 'Size_Desc06' then UnitQtyShipped6
			when 'Size_Desc07' then UnitQtyShipped7
			when 'Size_Desc08' then UnitQtyShipped8
			when 'Size_Desc09' then UnitQtyShipped9
			when 'Size_Desc10' then UnitQtyShipped10
			when 'Size_Desc11' then UnitQtyShipped11	
			when 'Size_Desc12' then UnitQtyShipped12
			when 'Size_Desc13' then UnitQtyShipped13
			when 'Size_Desc14' then UnitQtyShipped14
			when 'Size_Desc15' then UnitQtyShipped15
		end UnitQtyShipped,
		case SizeDescription
			when 'Size_Desc01' then UnitQtyOrdered1
			when 'Size_Desc02' then UnitQtyOrdered2
			when 'Size_Desc03' then UnitQtyOrdered3
			when 'Size_Desc04' then UnitQtyOrdered4
			when 'Size_Desc05' then UnitQtyOrdered5
			when 'Size_Desc06' then UnitQtyOrdered6
			when 'Size_Desc07' then UnitQtyOrdered7
			when 'Size_Desc08' then UnitQtyOrdered8
			when 'Size_Desc09' then UnitQtyOrdered9
			when 'Size_Desc10' then UnitQtyOrdered10
			when 'Size_Desc11' then UnitQtyOrdered11	
			when 'Size_Desc12' then UnitQtyOrdered12
			when 'Size_Desc13' then UnitQtyOrdered13
			when 'Size_Desc14' then UnitQtyOrdered14
			when 'Size_Desc15' then UnitQtyOrdered15
		end UnitQtyOrdered,
		case SizeDescription
			when 'Size_Desc01' then UnitQtyBO1
			when 'Size_Desc02' then UnitQtyBO2
			when 'Size_Desc03' then UnitQtyBO3
			when 'Size_Desc04' then UnitQtyBO4
			when 'Size_Desc05' then UnitQtyBO5
			when 'Size_Desc06' then UnitQtyBO6
			when 'Size_Desc07' then UnitQtyBO7
			when 'Size_Desc08' then UnitQtyBO8
			when 'Size_Desc09' then UnitQtyBO9
			when 'Size_Desc10' then UnitQtyBO10
			when 'Size_Desc11' then UnitQtyBO11	
			when 'Size_Desc12' then UnitQtyBO12
			when 'Size_Desc13' then UnitQtyBO13
			when 'Size_Desc14' then UnitQtyBO14
			when 'Size_Desc15' then UnitQtyBO15
		end UnitQtyBO,
		case SizeDescription
			when 'Size_Desc01' then CaseQtyShipped1
			when 'Size_Desc02' then CaseQtyShipped2
			when 'Size_Desc03' then CaseQtyShipped3
			when 'Size_Desc04' then CaseQtyShipped4
			when 'Size_Desc05' then CaseQtyShipped5
			when 'Size_Desc06' then CaseQtyShipped6
			when 'Size_Desc07' then CaseQtyShipped7
			when 'Size_Desc08' then CaseQtyShipped8
			when 'Size_Desc09' then CaseQtyShipped9
			when 'Size_Desc10' then CaseQtyShipped10
			when 'Size_Desc11' then CaseQtyShipped11	
			when 'Size_Desc12' then CaseQtyShipped12
			when 'Size_Desc13' then CaseQtyShipped13
			when 'Size_Desc14' then CaseQtyShipped14
			when 'Size_Desc15' then CaseQtyShipped15
		end CaseQtyShipped,
		case SizeDescription
			when 'Size_Desc01' then CaseQtyOrdered1
			when 'Size_Desc02' then CaseQtyOrdered2
			when 'Size_Desc03' then CaseQtyOrdered3
			when 'Size_Desc04' then CaseQtyOrdered4
			when 'Size_Desc05' then CaseQtyOrdered5
			when 'Size_Desc06' then CaseQtyOrdered6
			when 'Size_Desc07' then CaseQtyOrdered7
			when 'Size_Desc08' then CaseQtyOrdered8
			when 'Size_Desc09' then CaseQtyOrdered9
			when 'Size_Desc10' then CaseQtyOrdered10
			when 'Size_Desc11' then CaseQtyOrdered11	
			when 'Size_Desc12' then CaseQtyOrdered12
			when 'Size_Desc13' then CaseQtyOrdered13
			when 'Size_Desc14' then CaseQtyOrdered14
			when 'Size_Desc15' then CaseQtyOrdered15
		end CaseQtyOrdered,
		case SizeDescription
			when 'Size_Desc01' then CaseQtyBO1
			when 'Size_Desc02' then CaseQtyBO2
			when 'Size_Desc03' then CaseQtyBO3
			when 'Size_Desc04' then CaseQtyBO4
			when 'Size_Desc05' then CaseQtyBO5
			when 'Size_Desc06' then CaseQtyBO6
			when 'Size_Desc07' then CaseQtyBO7
			when 'Size_Desc08' then CaseQtyBO8
			when 'Size_Desc09' then CaseQtyBO9
			when 'Size_Desc10' then CaseQtyBO10
			when 'Size_Desc11' then CaseQtyBO11	
			when 'Size_Desc12' then CaseQtyBO12
			when 'Size_Desc13' then CaseQtyBO13
			when 'Size_Desc14' then CaseQtyBO14
			when 'Size_Desc15' then CaseQtyBO15
		end CaseQtyBO,
		Size
		
from ctxSales s
unpivot
(
  Size
  for SizeDescription in (Size_Desc01, Size_Desc02, Size_Desc03, Size_Desc04, Size_Desc05, Size_Desc06, Size_Desc07, Size_Desc08, Size_Desc09, Size_Desc10, Size_Desc11, Size_Desc12, Size_Desc13, Size_Desc14, Size_Desc15)
) u
)

select *
from	ctxSummary
where	UnitQtyOrdered <> 0;