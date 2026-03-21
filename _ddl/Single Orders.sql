;with ctxSales
as
(
select h.OrderNo,
		d.OrderLineNo,
		s.Style1,
		s.Style2,
		s.StyleColor,
		s.Description,
		h.OrderCategoryCode,
		h.CustomerNo,
		h.WhrseNo,
		h.SeasonNo,
		h.DivisionNo,
		h.ShipToNo,
		h.CarrierNo,
		h.OrderTypeCode,
		h.SalesmanCode,
		d.Salesman2Code,
		d.Salesman3Code,
		s.SizeCode,
		s.SellingPackQty,
		h.OHCreationDate,
		h.OHLstUpdBy,
		h.OHLstUpdDate,
		h.OHStatusCode,
		h.OrderDate,
		h.StartDelDate,
		h.OrderDatingDate,
		h.EndDelDate,
		h.CustPONo,
		h.OHProcessStatus,
		d.ODSuggRetail,
		d.ODSellingPrice,
		d.OD_BalShip_DolGross,
		d.ODBalShipDolNet,
		d.ODBalShipBulkQty,
		d.ODOrigBulkQty,
		d.ODOrigDolGross,
		d.ODOrigDolNet,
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
		d.OD_Orig_Qty01 UnitQtyOrdered1,
		d.OD_Orig_Qty02 UnitQtyOrdered2,
		d.OD_Orig_Qty03 UnitQtyOrdered3,
		d.OD_Orig_Qty04 UnitQtyOrdered4,
		d.OD_Orig_Qty05 UnitQtyOrdered5,
		d.OD_Orig_Qty06 UnitQtyOrdered6,
		d.OD_Orig_Qty07 UnitQtyOrdered7,
		d.OD_Orig_Qty08 UnitQtyOrdered8,
		d.OD_Orig_Qty09 UnitQtyOrdered9,
		d.OD_Orig_Qty10 UnitQtyOrdered10,
		d.OD_Orig_Qty11 UnitQtyOrdered11,
		d.OD_Orig_Qty12 UnitQtyOrdered12,
		d.OD_Orig_Qty13 UnitQtyOrdered13,
		d.OD_Orig_Qty14 UnitQtyOrdered14,
		d.OD_Orig_Qty15 UnitQtyOrdered15,
		0 CaseQtyOrdered1,
		0 CaseQtyOrdered2,
		0 CaseQtyOrdered3,
		0 CaseQtyOrdered4,
		0 CaseQtyOrdered5,
		0 CaseQtyOrdered6,
		0 CaseQtyOrdered7,
		0 CaseQtyOrdered8,
		0 CaseQtyOrdered9,
		0 CaseQtyOrdered10,
		0 CaseQtyOrdered11,
		0 CaseQtyOrdered12,
		0 CaseQtyOrdered13,
		0 CaseQtyOrdered14,
		0 CaseQtyOrdered15,
		d.OD_Balship_Qty01 UnitQtyBalance1,
		d.OD_Balship_Qty02 UnitQtyBalance2,
		d.OD_Balship_Qty03 UnitQtyBalance3,
		d.OD_Balship_Qty04 UnitQtyBalance4,
		d.OD_Balship_Qty05 UnitQtyBalance5,
		d.OD_Balship_Qty06 UnitQtyBalance6,
		d.OD_Balship_Qty07 UnitQtyBalance7,
		d.OD_Balship_Qty08 UnitQtyBalance8,
		d.OD_Balship_Qty09 UnitQtyBalance9,
		d.OD_Balship_Qty10 UnitQtyBalance10,
		d.OD_Balship_Qty11 UnitQtyBalance11,
		d.OD_Balship_Qty12 UnitQtyBalance12,
		d.OD_Balship_Qty13 UnitQtyBalance13,
		d.OD_Balship_Qty14 UnitQtyBalance14,
		d.OD_Balship_Qty15 UnitQtyBalance15,
		0 CaseQtyBalance1,
		0 CaseQtyBalance2,
		0 CaseQtyBalance3,
		0 CaseQtyBalance4,
		0 CaseQtyBalance5,
		0 CaseQtyBalance6,
		0 CaseQtyBalance7,
		0 CaseQtyBalance8,
		0 CaseQtyBalance9,
		0 CaseQtyBalance10,
		0 CaseQtyBalance11,
		0 CaseQtyBalance12,
		0 CaseQtyBalance13,
		0 CaseQtyBalance14,
		0 CaseQtyBalance15
from	StgOrderHeader h,
		StgOrderDetail d,
		DimStyles s,
		DimSizes sz
where	h.OrderNo = d.OrderNo
and		d.Style1 = s.Style1
and		d.Style2 = s.Style2
and		d.StyleColor = s.StyleColor
and		sz.SizeCode = s.SizeCode
and		d.SizePackCode = ''
)
, ctxSummary
as
(
select OrderNo,
		OrderLineNo,
		Style1,
		Style2,
		StyleColor,
		Description,
		OrderCategoryCode,
		CustomerNo,
		WhrseNo WarehouseNo,
		SeasonNo,
		DivisionNo,
		ShipToNo,
		CarrierNo,
		OrderTypeCode,
		SalesmanCode,
		Salesman2Code,
		Salesman3Code,
		SizeCode,
		SellingPackQty,
		OHCreationDate CreationDate,
		OHLstUpdBy ModifBy,
		OHLstUpdDate ModifDate,
		OHStatusCode StatusCode,
		OrderDate,
		StartDelDate,
		OrderDatingDate,
		EndDelDate,
		CustPONo,
		OHProcessStatus,
		ODSuggRetail SuggestedRetail,
		ODSellingPrice SellingPrice,
		OD_BalShip_DolGross BalanceGrossAmount,
		ODBalShipDolNet BalanceNetAmount,
		ODBalShipBulkQty BalanceBulkQty,
		ODOrigBulkQty OriginalBulkQty,
		ODOrigDolGross OriginalGrossAmount,
		ODOrigDolNet OriginalNetAmount,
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
			when 'Size_Desc01' then UnitQtyBalance1
			when 'Size_Desc02' then UnitQtyBalance2
			when 'Size_Desc03' then UnitQtyBalance3
			when 'Size_Desc04' then UnitQtyBalance4
			when 'Size_Desc05' then UnitQtyBalance5
			when 'Size_Desc06' then UnitQtyBalance6
			when 'Size_Desc07' then UnitQtyBalance7
			when 'Size_Desc08' then UnitQtyBalance8
			when 'Size_Desc09' then UnitQtyBalance9
			when 'Size_Desc10' then UnitQtyBalance10
			when 'Size_Desc11' then UnitQtyBalance11	
			when 'Size_Desc12' then UnitQtyBalance12
			when 'Size_Desc13' then UnitQtyBalance13
			when 'Size_Desc14' then UnitQtyBalance14
			when 'Size_Desc15' then UnitQtyBalance15
		end UnitQtyBalance,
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
			when 'Size_Desc01' then CaseQtyBalance1
			when 'Size_Desc02' then CaseQtyBalance2
			when 'Size_Desc03' then CaseQtyBalance3
			when 'Size_Desc04' then CaseQtyBalance4
			when 'Size_Desc05' then CaseQtyBalance5
			when 'Size_Desc06' then CaseQtyBalance6
			when 'Size_Desc07' then CaseQtyBalance7
			when 'Size_Desc08' then CaseQtyBalance8
			when 'Size_Desc09' then CaseQtyBalance9
			when 'Size_Desc10' then CaseQtyBalance10
			when 'Size_Desc11' then CaseQtyBalance11	
			when 'Size_Desc12' then CaseQtyBalance12
			when 'Size_Desc13' then CaseQtyBalance13
			when 'Size_Desc14' then CaseQtyBalance14
			when 'Size_Desc15' then CaseQtyBalance15
		end CaseQtyBalance,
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

