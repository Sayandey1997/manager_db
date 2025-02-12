import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';
import 'package:sql_manager/common_all/commonwidget/common_text.dart';
import 'package:sql_manager/common_all/custom_textfromfild.dart';
import 'package:sql_manager/common_all/mydatepicker.dart';
import 'package:sql_manager/modules/datamodel/commonObjects.dart';
import 'package:sql_manager/modules/detailsScreen.dart';
import 'package:sql_manager/util/constdata.dart';
import 'package:sql_manager/util/utility.dart';

class FilterBottomSheet extends StatefulWidget {
  FiltersGetData? filterData;
 String? priKey;
  FilterBottomSheet({ super.key,required this.filterData,required this.priKey});

  @override
  State<FilterBottomSheet> createState() => _FilterBottomSheetState();
}

class _FilterBottomSheetState extends State<FilterBottomSheet> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding:
      EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
      child: SingleChildScrollView(
        padding: EdgeInsets.only(bottom: 10),
        child: Container(
          margin: EdgeInsets.symmetric(vertical: 5),
          padding: EdgeInsets.all(12),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              if(!widget.filterData!.deleteallActive)
                filterByIdMob(true,widget.filterData!.db,widget.priKey),
              SizedBox(height: 10),
              if(!widget.filterData!.deleteallActive)
                filterByDateMob(widget.filterData!.db, true),
              SizedBox(height: 10),
             // if(!Utility.checkEmpty(widget.filterData!.myResponce)&&!Utility.checkEmpty(widget.filterData!.myResponce['count']))
                filterByLengthMob(widget.filterData!.db,true),
              SizedBox(height: 30),
              SizedBox(
                  width:double.infinity,
                  height: 45,
                  child: ElevatedButton(onPressed: (){
                    Navigator.pop(context,FiltersData(searchId: widget.filterData!.searchCon.text,picDateRange: widget.filterData!.picdaterange,dropDownValue:dropDownValue,dateRange:  widget.filterData!.dateRange,picRange: widget.filterData!.picrange ));
                  }, child: Text('Continue')))
            ],
          ),
        ),
      ),
    );
  }

  Container filterByLengthMob(String? db,bool isActive) {
    return Container(
      width:double.infinity,
      height: 50,
      padding: EdgeInsets.only(left: 10,right: 12),
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(cBorderRadius),
          border: Border.all(color:grey)),
      child: DropdownButtonHideUnderline(
        child: DropdownButton(
          focusColor: transparent,
          value: dropDownValue,
          icon: const Icon(Icons.keyboard_arrow_down),
          items: shortLengthItems.map((String items) {
            return DropdownMenuItem(
              value: items,
              child: Text(items),
            );
          }).toList(),
          onChanged: (String? newValue){
            setState(() {
              dropDownValue = newValue!;
            });
          },
        ),
      ),
    );
  }

  InkWell filterByDateMob(String? db, bool isMobile) {
    return InkWell(
      hoverColor: transparent,
      onTap: () async {
        await pickDateRange();
        if(Utility.checkEmpty(widget.filterData!.picrange)){
          //showCustomToast(fToast, false, "Please Select Date");
          print ("Please Select Date");
        }
      },
      child: Container(
        width:isMobile?double.infinity:250,
        height:isMobile?45: 75,
        padding: EdgeInsets.only(left: 10,right: 15),
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(cBorderRadius),
            border: Border.all(color: grey)),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          // mainAxisSize: MainAxisSize.min,
          children: [
            commonText (
                data:  widget.filterData!.picrange??'Date Filter (Created_At)'
            ),
          Utility.checkEmpty(widget.filterData!.picrange)?Icon(Icons.calendar_month_outlined,color: grey):InkWell(child: Icon(Icons.close,color: grey),onTap: (){
           setState(() {
             widget.filterData!.picrange=null;
              widget.filterData!.dateRange=null;
             widget.filterData!.picdaterange=null;
           });
          },)
           ],
        ),
      ),
    );
  }

  Container filterByIdMob(bool isMobile, String? db,String? priKey,) {

    return Container(
        width:isMobile?double.infinity:250,
        height:isMobile?null: 100,
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(cBorderRadius),
            border: Border.all(color:grey)),
        padding: EdgeInsets.symmetric(vertical: 0.0, horizontal: 10),
        child: TextFormField(
          maxLength: 10,
          controller: widget.filterData!.searchCon,
          keyboardType: TextInputType.number,
          inputFormatters: <TextInputFormatter>[
            FilteringTextInputFormatter.digitsOnly
          ], // Onl
          onChanged: (value) {
            setState(() {
            });
          },
          decoration: InputDecoration(
              border: InputBorder.none,
              counterText: "",
              hintStyle:TextStyle(color: black,fontSize: 14) ,
              hintText: "Search ${priKey == null ?'':priKey}",
              suffixIcon: widget.filterData!.searchCon.text.isEmpty?Icon(Icons.search):IconButton(onPressed: (){
                widget.filterData!.searchCon.clear();
                setState(() {
                  });}, icon: Icon(Icons.clear))
          ),
        )
    );
  }

  Future pickDateRange() async {
    MyFilterData? newDateRange = await showMyDateRangePicker(
      context: context,
      initialDateRange:widget.filterData!.dateRange,
      firstDate: DateTime(2019),
      lastDate: DateTime(DateTime.now().year+1),
      isRange: true,
      isGAnalytics: true,
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme:  ColorScheme.light(
              primary:black, // <-- SEE HERE
              onPrimary: white, // <-- SEE HERE
              onSurface:black, // <-- SEE HERE
            ),
            textButtonTheme: TextButtonThemeData(
              style: TextButton.styleFrom(
                backgroundColor: black, // button text color
              ),
            ),
          ),
          child: child!,
        );
      },
    );
    if (newDateRange == null) return;
    if (newDateRange.dateTimeRange == null) {
      widget.filterData!.dateRange = DateTimeRange(start: DateTime.now().subtract(Duration(days: 0)), end: DateTime.now().subtract(Duration(days: 0)));
      return;
    }
    setState(() {
      widget.filterData!.dateRange = newDateRange.dateTimeRange ?? widget.filterData!.dateRange;
      widget.filterData!.dateRange = newDateRange.dateTimeRange!;
      if(!Utility.checkEmpty(widget.filterData!.dateRange)){
        String formatedstartdate = DateFormat('yyyy-MM-dd').format(widget.filterData!.dateRange!.start);
        String formatedenddate = DateFormat('yyyy-MM-dd').format(widget.filterData!.dateRange!.end);
        widget.filterData!.picdaterange = {"fromdate": formatedstartdate, "todate": formatedenddate};
        widget.filterData!.picrange = "$formatedstartdate - $formatedenddate";
        widget.filterData!.picdaterange = {"fromdate": formatedstartdate, "todate": formatedenddate};
      }

    });
  }

}
