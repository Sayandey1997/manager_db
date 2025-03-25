import 'package:flutter/material.dart';
import 'package:sql_manager/common_all/constants/constants.dart';
import 'package:sql_manager/modules/home/theme/data.dart';
import 'package:sql_manager/r_widget/r_container.dart';
import 'package:sql_manager/r_widget/r_input_text.dart';
import 'package:sql_manager/r_widget/r_svgicon.dart';
import 'package:sql_manager/r_widget/r_text.dart';


class RCommonPopupTextField extends StatefulWidget {
  final String title;
  final String labelText;
  final String hintText;
  final String errorText;
  final String projectText;
  final bool isValidationRequired;
  final String? errorMessage;
  final String? Function(String?)? validate;
  final void Function(TextEditingController controller)? onTap;
  final void Function()? onDismiss;
  const RCommonPopupTextField({super.key,required this.title,this.labelText = '', this.hintText = '', this.errorText = 'Please enter the project name',this.projectText = 'Continue',this.onDismiss,this.onTap,this.isValidationRequired=true, this.errorMessage = '', this.validate});


  @override
  State<RCommonPopupTextField> createState() => _RCommonPopupTextFieldState();
}

class _RCommonPopupTextFieldState extends State<RCommonPopupTextField> {
  final _createFieldKey = GlobalKey<FormFieldState>();
   final _formRCommonPopupTextFieldKey = GlobalKey<FormState>();
   final TextEditingController _controller = TextEditingController();
   bool isError = false;

  @override
  Widget build(BuildContext context) {
    return Dialog(
      alignment: Alignment.center,
      child: Container(
        height:isError?254+20: 254,
        width: 430,
        padding: EdgeInsets.symmetric(horizontal: 35,vertical: 24),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(4),
            color: AppThemes.getCardColor(),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                RText(
                  text: widget.title,
                  style: TextStyleTypography.typoMediumStyle24,
                    color: AppThemes.getIconColor(),
                ),
                InkWell(
                  onTap: (){
                    /*if(widget.onDismiss==null){
                      CustomNavigationHelper.router.pop();
                    }else{
                      widget.onDismiss?.call();
                    }*/
                  },
                  child: RContainer(
                    decoration: BoxDecoration(
                        color: AppThemes.getBackgroundColor(),
                      borderRadius: BorderRadius.circular(4),
                    ),
                    padding: 3,
                      child: RSVGIcon(
                      imageName: "remove",
                      imagePath: "svg",
                      height: 24.0,
                      width: 24.0,
                        color: AppThemes.getIconColor(),
                    ),
                  ),
                )
              ],
            ),
            SizedBox(
              height: 24,
            ),
            Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                RText(
                  text: widget.labelText,
                  style: TextStyleTypography.typoMediumStyle14,
                    color: AppThemes.getIconColor(),
                ),
                SizedBox(height: 6,),
                Form(
                  key: _formRCommonPopupTextFieldKey,
                  child: RInputText(
                    key: _createFieldKey,
                    controller: _controller,
                    isValidationRequired: widget.isValidationRequired,
                    borderWidth: 1,
                      borderColor: AppThemes.getShadowColor(),
                    hintTextString: widget.hintText,
                      hintStyle: TextStyle(
                        fontSize: 14,
                        color: AppThemes.getShadowColor(),
                      ),
                    contentPadding: const EdgeInsets.only(left: 12.0, top: 4.0, right: 12, bottom: 4),
                    cursorColor: ColorConstants.white11,
                    errorMessage: widget.errorText,
                    fontSize: 14,
                    focusColor: ColorConstants.white,
                    inputType: InputType.Text,
                    cornerRadius: 4,
                    height: isError?48+20:48,
                    customErrorMessage: widget.errorMessage,
                    validator:widget.validate,
                  ),
                )
              ],
            ),
            SizedBox(
              height: 24,
            ),
            InkWell(
              onTap: (){
                if(widget.isValidationRequired){
                  if(_formRCommonPopupTextFieldKey.currentState!.validate()){
                    setState(() {
                      isError = false;
                    });
                    widget.onTap?.call(_controller);
                    Navigator.pop(context);
                  }else{
                    setState(() {
                      isError = true;
                    });
                  }
                }else{
                  widget.onTap?.call(_controller);
                  Navigator.pop(context);
                }

              },
              child: RContainer(
                width: double.infinity,
                height: 44,
                alignment: Alignment.center,
                decoration: ShapeDecoration(
                  color: ColorConstants.information0,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)
                  )
                ),
                child: RText(
                  text: widget.projectText,
                  color: ColorConstants.white,
                ),
              ),
            )
          ],
        ),
      )
    );
  }
}
