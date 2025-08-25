import 'package:desktop_drop/desktop_drop.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_dropzone/flutter_dropzone.dart';
import 'package:kuick_diagram/Common/common_all/common_function.dart';
import 'package:kuick_diagram/Common/helper/hover_builder.dart';
import 'package:kuick_diagram/Common/helper/mouse_scroll_behaviour.dart';
import 'package:kuick_diagram/constants/constants.dart';
import 'package:kuick_diagram/home/bloc/home_bloc.dart';
import 'package:kuick_diagram/home/bloc/home_event.dart';
import 'package:kuick_diagram/home/bloc/home_state.dart';
import 'package:kuick_diagram/home/editor_dashboard/dashboard/left_panel/new_dashboard_left_panel.dart';
import 'package:kuick_diagram/home/theme/data.dart';
import 'package:kuick_diagram/r_widget/r_container_button.dart';
import 'package:kuick_diagram/r_widget/r_input_text.dart';
import 'package:kuick_diagram/r_widget/r_popupmenubutton.dart';
import 'package:kuick_diagram/r_widget/r_svgicon.dart';
import 'package:kuick_diagram/r_widget/r_switch.dart';
import 'package:kuick_diagram/r_widget/r_text.dart';

class NewDashboardCommonImportView extends StatefulWidget implements PreferredSizeWidget {
  final void Function(int)? onGoTap;
  const NewDashboardCommonImportView({super.key, this.onGoTap});

  @override
  State<NewDashboardCommonImportView> createState() => _NewDashboardCommonImportViewState();

  @override
  Size get preferredSize => const Size.fromHeight(74);
}

class _NewDashboardCommonImportViewState extends State<NewDashboardCommonImportView> {
  List<String> characterSets = [
    /*'iso-8859-6',
    'iso-8859-7',
    'iso-8859-8',
    'iso-8859-9',
    'iso-8859-10',
    'iso-8859-11',
    'iso-8859-13',
    'iso-8859-14',
    'iso-8859-15',
    'iso-8859-16',
    'windows-1250',
    'windows-1251',
    'windows-1252',
    'windows-1256',
    'windows-1257',
    'koi8-r',
    'big5',
    'gb2312',
    'utf-16',
    'utf8',*/
    'utf-8',
  ];
  ValueNotifier<String> selectedCharacterSetsList = ValueNotifier<String>("utf-8");
  List<String> formatSets = [
    'SQL'
    /*'CSV',
    'JSON'*/
  ];
  ValueNotifier<String> selectedFormatSetsList = ValueNotifier<String>("SQL");
  List<String> formatCompatibility = [
    'NONE',
    'ANSI',
    'DB2',
    'MAXDB',
    'MYSQL323',
    'MYSQL40',
    'MSSQL',
    'ORACLE',
    'TRADITIONAL'
  ];
  ValueNotifier<String> selectedFormatCompatibilityList = ValueNotifier<String>("NONE");
  final ValueNotifier<int> _skipQuery = ValueNotifier<int>(0);
  final ValueNotifier<bool> partialImportSwitch = ValueNotifier<bool>(false);
  final ValueNotifier<bool> otherOptionSwitch = ValueNotifier<bool>(true);
  final ValueNotifier<bool> formalOptionSwitch = ValueNotifier<bool>(true);
  final TextEditingController _charSetController = TextEditingController();
  final TextEditingController _fileUploadController = TextEditingController();
  final TextEditingController _formatController = TextEditingController();
  final TextEditingController _formatCompatibilityController = TextEditingController();
  ValueNotifier<PlatformFile?> selectedFile = ValueNotifier<PlatformFile?>(null);
  late DropzoneViewController dropzoneController;
  ValueNotifier<bool> isHighlighted = ValueNotifier<bool>(false);
  late HomeBloc homeBloc;

  @override
  void initState() {
    super.initState();
    _charSetController.text="utf-8";
    _formatController.text = "SQL";
    _formatCompatibilityController.text="NONE";
    homeBloc= BlocProvider.of<HomeBloc>(context,listen: false);

  }
  void _increment() {
    _skipQuery.value++;

  }

  void _decrement() {
    if (_skipQuery.value > 0){
      _skipQuery.value--;

    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
        decoration: BoxDecoration(
          color: AppThemes.color5,
        ),
        height: double.infinity,
        width: double.infinity,
        child: ScrollConfiguration(
          behavior: MyCustomScrollBehavior(),
          child: SingleChildScrollView(
            scrollDirection: Axis.vertical,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Container(
                    width: MediaQuery.sizeOf(context).width-Constants.editorLeftPanelWidth,
                    decoration: BoxDecoration(
                      color: AppThemes.color1,
                    ),
                    child: Padding(
                      padding: const EdgeInsets.only(left:12,right:12.0, top:9,bottom: 9),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          RText(
                            text: "Importing into the table \"${Constants.tableName}\"",
                            style: TextStyleTypography.typoNormalStyle14.copyWith(
                                fontWeight: FontWeight.w500,
                                fontSize: 13,
                                color: AppThemes.color9
                            ),
                          )
                        ],
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 1),
                fileToImportView(),
                //partialImportView(),
                //otherOptionView(),
                formatView(),
                //formalSpecificview(),
                Align(
                  alignment: Alignment.topRight,
                  child: Padding(
                    padding: const EdgeInsets.only(left: 10,top:20,bottom:20.0),
                    child:  SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          SizedBox(width: 5,),
                          BlocBuilder<HomeBloc, HomeState>(
                              buildWhen: (previous, current) =>
                              previous.isTableImportLoading != current.isTableImportLoading ,
                              builder: (context, state) {
                                final isLoading = state.isTableImportLoading ?? false;
                                return HoverBuilder(
                                    builder: (isHovered) {
                                      return RContainerButton(
                                        isLoading: isLoading,
                                        loadingWidget: const SizedBox(
                                          height: 20,
                                          width: 20,
                                          child: CircularProgressIndicator(
                                            strokeWidth: 2,
                                            valueColor: AlwaysStoppedAnimation<Color>(AppThemes.notificationCountColor),
                                          ),
                                        ),
                                        innerPadding: EdgeInsets.only(left: 10,right: 10),
                                        text: "Import",
                                        height: 31,
                                        width: 78,
                                        bgColor:  isHovered?AppThemes.blueHoverColor:AppThemes.appBlueColor,
                                        borderRadius: 4.0,
                                        isIconSvg: false,
                                        svgIconLeft: Padding(
                                          padding: const EdgeInsets.only(left:5.0),
                                          child: RSVGIcon(
                                            imageName: "contact_plus",
                                            imagePath: "svg",
                                            color:AppThemes.notificationCountColor,
                                            height: 15,
                                            width: 15,
                                          ),
                                        ),
                                        textStyle: TextStyleTypography.typoNormalStyle12.copyWith(
                                          fontWeight: FontWeight.w400,
                                          color:AppThemes.notificationCountColor,
                                        ),
                                        onPressed: () {
                                          if(_formatController.text.toLowerCase()=="sql"){
                                            if(selectedFile.value!=null){
                                              final input = _fileUploadController.text.trim();

                                              if (input.isEmpty) {
                                                showToastMessage(context, false, "Please select or paste a file path/URL");
                                                return;
                                              }
                                              if (input.startsWith("http://") || input.startsWith("https://")) {
                                                print("User entered a URL: $input");
                                                showToastMessage(context, false, "Import from URL not implemented yet.");
                                                return;
                                              }
                                              if(kIsWeb){
                                                homeBloc.add(
                                                  ImportTableEvent(
                                                    params: {
                                                      'db_name': Constants.dbName,
                                                    },
                                                    fileBytes: selectedFile.value!.bytes!,
                                                    fileName: selectedFile.value!.name,
                                                  ),
                                                );
                                              }else{
                                                homeBloc.add(
                                                  ImportTableEvent(
                                                    params: {
                                                      'db_name': Constants.dbName,
                                                    },
                                                    filePath: selectedFile.value!.path??"",
                                                    fileName: selectedFile.value!.name,
                                                  ),
                                                );
                                              }

                                            }else{
                                              showToastMessage(context, false, "Please select a file");
                                            }

                                          }
                                          else{
                                            showToastMessage(context, false, "Only SQL format is supported");
                                          }

                                        },
                                      );
                                    }
                                );
                              }
                          ),
                          SizedBox(width: 16,),
                        ],
                      ),
                    ),
                  ),
                )

              ],
            )
          ),
        )
    );
  }
  Widget fileToImportView(){
    return Stack(
      children: [
        Container(
          width: double.infinity,
          decoration: BoxDecoration(
            color: AppThemes.color5,
            borderRadius: BorderRadius.circular(0),
          ),
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.only(left:16,right:16.0,top:15.0),
                  child: RText(
                    text: "File to import:",
                    style: TextStyleTypography.typoNormalStyle14.copyWith(
                        fontWeight: FontWeight.w500,
                        fontSize: 13,
                        color: AppThemes.color9
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(left:16,right:16.0,top:16.0),
                  child: RText(
                    text: "File may be compressed (gzip, bzip2, zip) or uncompressed",
                    style: TextStyleTypography.typoNormalStyle14.copyWith(
                      fontWeight: FontWeight.w400,
                      fontSize: 13,
                        color: AppThemes.color8
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(left:16,right:16.0,top: 12.0),
                  child: Text.rich(
                    TextSpan(
                      children: [
                        TextSpan(text: 'A compressed file’s name must end in ', style: TextStyleTypography.typoNormalStyle14.copyWith(
                          fontWeight: FontWeight.w400,
                          fontSize: 13,
                          color: AppThemes.color8
                        )),
                        TextSpan(text: '.[format].[compression]. ', style: TextStyleTypography.typoNormalStyle14.copyWith(
                            fontWeight: FontWeight.w400,
                            fontSize: 13,
                            color: AppThemes.color9
                        )),
                        TextSpan(text: 'Example. ', style: TextStyleTypography.typoNormalStyle14.copyWith(
                          fontWeight: FontWeight.w400,
                          fontSize: 13,
                            color: AppThemes.color8
                        )),
                        TextSpan(text: '.sql.zip', style: TextStyleTypography.typoNormalStyle14.copyWith(
                            fontWeight: FontWeight.w400,
                            fontSize: 13,
                            color: AppThemes.color9
                        )),
                      ],
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(left:16,right:16.0,top: 28),
                  child: RText(
                    text: "Browse your computer: (Max: 300MB)",
                    style: TextStyleTypography.typoNormalStyle14.copyWith(
                        fontWeight: FontWeight.w500,
                        fontSize: 13,
                        color: AppThemes.color9
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(left:16,top: 12),
                  child: InkWell(
                    onTap: (){
                      _pickFile();
                    },
                    child: HoverBuilder(
                        builder: (isHovered) {
                          return Container(
                            width: (MediaQuery.of(context).size.width-leftPanelWidth.value-64)/2,
                            height: 30,
                            decoration: BoxDecoration(
                                color: AppThemes.color4,
                                borderRadius: BorderRadius.circular(4),
                                border:  Border.all( color: isHovered?AppThemes.blueHoverColor:ColorConstants.transparent, width: .5,)
                            ),
                            child: Row(
                              children: [
                                Padding(
                                  padding: const EdgeInsets.only(left:18,right:18.0,top:0.0,bottom:0.0),
                                  child: RText(
                                    text: "Choose file",
                                    style: TextStyleTypography.typoNormalStyle14.copyWith(
                                        fontWeight: FontWeight.w400,
                                        fontSize: 14,
                                        color: AppThemes.color9
                                    ),
                                  ),
                                ),
                                Expanded(
                                  child: Container(
                                    padding: const EdgeInsets.only(left:10,right:10.0,top:5.0,bottom:5.0),
                                    decoration: BoxDecoration(
                                      color: AppThemes.canvasBg,
                                      borderRadius: BorderRadius.circular(4),
                                    ),
                                    child: ValueListenableBuilder<PlatformFile?>(
                                      valueListenable: selectedFile,
                                      builder: (context, file, _) {
                                        return RText(
                                          text: file != null ? file.name : "No file chosen",
                                          style: TextStyleTypography.typoNormalStyle14.copyWith(
                                              fontWeight: FontWeight.w400,
                                              fontSize: 14,
                                              color: AppThemes.color8
                                          ),
                                        );
                                      },
                                    ),
                                  ),
                                )
                              ],
                            ),
                          );
                        }
                    ),
                  ),
                ),
               /* Container(
                  width: (MediaQuery.sizeOf(context).width-leftPanelWidth.value-32)/2,
                  padding: const EdgeInsets.only(left:16,top: 12),
                  child: HoverBuilder(
                    builder: (isHovered) {
                      return Row(
                        children: [
                          InkWell(
                            onTap: (){
                              _pickFile();
                            },
                            splashColor: Colors.transparent,
                            highlightColor: Colors.transparent,
                            hoverColor: Colors.transparent,
                            child: Container(
                              decoration: BoxDecoration(
                                color: AppThemes.canvasBg,
                                  borderRadius: BorderRadius.all(Radius.circular(4)),
                              ),
                              child: Padding(
                                padding: const EdgeInsets.only(left:10,right:10.0,top:5.0,bottom:5.0),
                                child: RText(
                                  text: "Upload",
                                  style: TextStyleTypography.typoNormalStyle14.copyWith(
                                      fontWeight: FontWeight.w400,
                                      fontSize: 12,
                                      color: AppThemes.color9
                                  ),
                                ),
                              ),
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.only(left: 10.0, right: 10.0),
                            child: RText(
                              text: "OR",
                              style: TextStyleTypography.typoNormalStyle14.copyWith(
                                  fontWeight: FontWeight.w400,
                                  fontSize: 12,
                                  color: AppThemes.color9
                              ),
                            ),
                          ),
                          Expanded(
                            child: ValueListenableBuilder<PlatformFile?>(
                              valueListenable: selectedFile,
                              builder: (context, file, _) {
                                return HoverBuilder(
                                    builder: (isHovered) {
                                      return SizedBox(
                                        height: 28,
                                        child: TextFormField(
                                          decoration: InputDecoration(
                                            contentPadding: const EdgeInsets.only(left: 8),
                                            filled: true,
                                            fillColor: AppThemes.canvasBg,
                                            hintText: "Paste URL",
                                            hintStyle: TextStyleTypography.typoNormalStyle12.copyWith(
                                              fontWeight: FontWeight.w400,
                                              color: AppThemes.color8, // lighter color for hint
                                            ),
                                            border: OutlineInputBorder(
                                              borderSide: BorderSide(color: isHovered?AppThemes.appBlueColor:ColorConstants.transparent),
                                              borderRadius: const BorderRadius.all(Radius.circular(4)),
                                            ),
                                            enabledBorder: OutlineInputBorder(
                                              borderSide: BorderSide(color: isHovered?AppThemes.appBlueColor:ColorConstants.transparent),
                                              borderRadius: const BorderRadius.all(Radius.circular(4)),
                                            ),
                                            focusedBorder: const OutlineInputBorder(
                                              borderSide: BorderSide(color: AppThemes.appBlueColor),
                                              borderRadius: const BorderRadius.all(Radius.circular(4)),
                                            ),
                                          ),
                                          controller: _fileUploadController,
                                          style: TextStyleTypography.typoNormalStyle12.copyWith(
                                            fontWeight: FontWeight.w400,
                                            color: AppThemes.color9,
                                          ),
                                        ),
                                      );
                                    }
                                );
                              },
                            ),
                          )
                        ],
                      );
                    }
                  ),
                ),*/
                Padding(
                  padding: const EdgeInsets.only(left:16,right:16.0,top:28.0),
                  child: RText(
                    text: "You may also drag and drop a file on any page",
                    style: TextStyleTypography.typoNormalStyle14.copyWith(
                      fontWeight: FontWeight.w400,
                      fontSize: 13,
                      color: AppThemes.color8,
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(left:16,right:16.0,top: 25,bottom: 12.0),
                  child: RText(
                    text: "Character set of the file:",
                    style: TextStyleTypography.typoNormalStyle14.copyWith(
                        fontWeight: FontWeight.w500,
                        fontSize: 13,
                      color: AppThemes.color9,
                    ),
                  ),
                ),
                Container(
                  width: (MediaQuery.sizeOf(context).width-leftPanelWidth.value-32)/2,
                  padding: const EdgeInsets.only(left: 16.0,bottom: 15.0),
                  child: RPopupMenuButton(
                    tooltip: "",
                    constraints: BoxConstraints.tightFor(width: (MediaQuery.sizeOf(context).width-leftPanelWidth.value-64)/2),
                    padding: EdgeInsets.zero,
                    backgroundColor: AppThemes.canvasBg,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(4.0),
                      side: BorderSide(
                        color: AppThemes.color4, width: 0.8,
                      ),
                    ),
                    children: List.generate(characterSets.length, (idx) {
                      final item = characterSets[idx];
                      return ValueListenableBuilder<String>(
                          valueListenable: selectedCharacterSetsList,
                          builder: (context, _selectedCharacterSetsList, child) {
                            final isSelected = item == _selectedCharacterSetsList;
                            return Container(
                              width: double.infinity,
                              color: isSelected ? AppThemes.color7 : ColorConstants.transparent,
                              padding: const EdgeInsets.symmetric(vertical: 5, horizontal: 10),
                              child: ScrollConfiguration(
                                behavior: MyCustomScrollBehavior(),
                                child: SingleChildScrollView(
                                  scrollDirection: Axis.horizontal,
                                  child: Row(
                                    children: [
                                      Text(
                                        item,
                                        style: TextStyle(
                                            fontSize: 10,
                                            fontWeight: FontWeight.w400,
                                            color: AppThemes.color9
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            );
                          }
                      );
                    }),
                    onTap: List.generate(characterSets.length, (selectedIndex) {
                      final item = characterSets[selectedIndex];
                      return () {
                        _charSetController.text=item;
                        selectedCharacterSetsList.value= item;
                      };
                    }),
                    child: HoverBuilder(
                      builder: (isHovered) {
                        return IgnorePointer(
                            ignoring: true,
                            child: RInputText(
                              readOnly: true,
                              maxLines: 1,
                              isDense: true,
                              controller:_charSetController,
                              labelText: '',
                              isEndContainerShow: true,
                              height: 30,
                              width: MediaQuery.of(context).size.width-leftPanelWidth.value-37.5,
                              isValidationRequired: false,
                              contentPadding: const EdgeInsets.only(
                                  left: 10.0, top: 4.0, right: 0, bottom: 4),
                              enabled: true,
                              color: AppThemes.color9,
                              cursorColor: AppThemes.color9,
                              bgColor: AppThemes.canvasBg,
                              textFieldDecorationFilled:true,
                              hintTextColor: AppThemes.color8,
                              borderColor:  isHovered? AppThemes.blueHoverColor : ColorConstants.transparent,
                              focusColor: AppThemes.color4,
                              borderType: BorderType.Default,
                              isSetting: true,
                              fontSize: 14,
                              verticalGap: 14,
                              cornerRadius: 4,
                              hintTextString: "",
                              borderWidth: 1,
                              fontWeight: FontWeight.w400,
                              inputType: InputType.Text,
                              isDropDownShow: true,
                              inputTextSuffixShow: false,
                              suffixBoxContraints: const BoxConstraints(minWidth: 16, minHeight: 30),
                              suffixIcon: Padding(
                                padding: EdgeInsets.only(left: 0.0, right: 10.0),
                                child: InkWell(
                                  onTap:(){

                                  },
                                  child: RSVGIcon(
                                    imageName: "arrow_down",
                                    imagePath: "svg",
                                    height: 16.0,
                                    width: 16.0,
                                    color:AppThemes.color9,
                                  ),
                                ),
                              ),
                              onChange: (val) {

                              },
                              onTab: (){

                              },
                            )
                        );
                      }
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        Positioned.fill(
          child: IgnorePointer(
            // This allows taps to pass through when not dragging
            ignoring: !isHighlighted.value,
            child: kIsWeb?
            DropzoneView(
              operation: DragOperation.copy,
              onCreated: (controller) => dropzoneController = controller,
              onHover: () {
                isHighlighted.value = true;
              },
              onLeave: () {
                isHighlighted.value = false;
              },
              onDropFile: (file) async {
                isHighlighted.value = false;
                final name = file.name;
                final extension = name.split('.').last.toLowerCase(); // Extract extension
                // Allowed extensions
                const allowedExtensions = ['sql', 'zip', 'gz', 'bz2'];
                if (!allowedExtensions.contains(extension)) {
                  showToastMessage(context, false,'Unsupported file type "$extension". Please select a file with one of the following extensions: .sql, .zip, .gz, .bz2');
                  return;
                }
                final bytes = await dropzoneController.getFileData(file);
                _handleSelectedFile(PlatformFile(name: name, size: bytes.length, bytes: bytes));
              },
            ):
            DropTarget(
              onDragEntered: (details) => isHighlighted.value = true,
              onDragExited: (details) => isHighlighted.value = false,
              onDragDone: (details) async {
                isHighlighted.value = false;

                for (final file in details.files) {
                  final name = file.name;
                  final extension = name.split('.').last.toLowerCase();

                  const allowedExtensions = ['sql', 'zip', 'gz', 'bz2'];
                  if (!allowedExtensions.contains(extension)) {
                    showToastMessage(context, false,
                        'Unsupported file type "$extension". Allowed: .sql, .zip, .gz, .bz2');
                    continue;
                  }
                  final size = await file.length();
                  // Desktop/mobile: use file.path and size
                  _handleSelectedFile(PlatformFile(
                    name: name,
                    size: size,
                    path: file.path,
                  ));
                }
              }, child:Center(
                child: Text(""),
              ),
             
            ),
          ),
        ),
        ValueListenableBuilder<bool>(
            valueListenable: isHighlighted,
            builder: (context, _isHighlighted, child) {
              return _isHighlighted?
              Positioned.fill(
                child: Container(
                  color: Colors.blue.withOpacity(0.2),
                ),
              ):
              Container();
            }
        ),
      ],
    );

  }

  Widget partialImportView() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.only(left:16,right:16.0,top:25.0,bottom: 10.0),
                child: RText(
                  text: "Partial import:",
                  style: TextStyleTypography.typoNormalStyle14.copyWith(
                      fontWeight: FontWeight.w500,
                      fontSize: 13,
                      color: AppThemes.color9,
                  ),
                ),
              ),
            ],
          ),
        ),
        Container(
          width: double.infinity,
          decoration: BoxDecoration(
            color: AppThemes.color5,
            borderRadius: BorderRadius.circular(0),
          ),
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.only(left:14,right:16.0,top:14.0),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(top:2.0),
                        child: ValueListenableBuilder<bool>(
                          valueListenable: partialImportSwitch,
                          builder: (context, value, child) {
                            return RSwitch(
                              height: 15,
                              width: 29,
                              value: value,
                              activeTrackColor: AppThemes.appBlueColor,
                              inactiveTrackColor: AppThemes.color4,
                              activeColor: AppThemes.notificationCountColor,
                              inactiveThumbColor: AppThemes.notificationCountColor,
                              onChanged: (bool newValue) {
                                partialImportSwitch.value = newValue;
                              },
                            );
                          },
                        ),
                      ),
                      SizedBox(width: 10.0,),
                      Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          RText(
                            text: "Allow the interruption of an import in case the script detects it is close to the PHP timeout limit",
                            style: TextStyleTypography.typoNormalStyle14.copyWith(
                                fontWeight: FontWeight.w400,
                                fontSize: 14,
                                color: AppThemes.color9,
                            ),
                          ),
                          SizedBox(height: 13.5,),
                          RText(
                            text: "This might be a good way to import large files, however it can break trasactions",
                            style: TextStyleTypography.typoNormalStyle14.copyWith(
                                fontWeight: FontWeight.w400,
                                fontSize: 12,
                                color: AppThemes.color8,
                            ),
                          ),
                        ],
                      )
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(left:16,right:16.0,top:25.0),
                  child: RText(
                    text: "Skip this number of queries (for SQL) starting from the first one:",
                    style: TextStyleTypography.typoNormalStyle14.copyWith(
                        fontWeight: FontWeight.w400,
                        fontSize: 13,
                        color: AppThemes.color8,
                    ),
                  ),
                ),
                Container(
                  width: (MediaQuery.sizeOf(context).width-leftPanelWidth.value-32)/2,
                  padding: const EdgeInsets.only(left:16,top:12.0,bottom: 14.0),
                  child: HoverBuilder(
                    builder: (isHovered) {
                      return Container(
                        height: 30,
                        decoration: BoxDecoration(
                          color: AppThemes.canvasBg,
                          border: Border.all(color: isHovered? AppThemes.blueHoverColor : ColorConstants.transparent),
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Expanded(
                              child: Padding(
                                padding: const EdgeInsets.only(left: 10.0,right: 10.0),
                                child: ValueListenableBuilder<int>(
                                    valueListenable: _skipQuery,
                                    builder: (context,skipQuery,child) {
                                      return Container(
                                        child:  RText(
                                          text: "$skipQuery",
                                          style: TextStyleTypography.typoNormalStyle14.copyWith(
                                              fontWeight: FontWeight.w400,
                                              color: AppThemes.color9,
                                          ),
                                        ),
                                      );
                                    }
                                ),
                              ),
                            ),
                            Container(
                              height: 30,
                              width: 17,
                              decoration: BoxDecoration(
                                color: AppThemes.color4,
                                borderRadius: const BorderRadius.only(
                                  topRight: Radius.circular(4),
                                  bottomRight: Radius.circular(4),
                                ),
                              ),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  InkWell(
                                      onTap: _increment,
                                      child: Icon(
                                        Icons.keyboard_arrow_up ,
                                        color: AppThemes.color9,
                                        size: 12.0, // Custom arrow size
                                      )
                                  ),
                                  InkWell(
                                      onTap: _decrement,
                                      child: Icon(
                                        Icons.keyboard_arrow_down,
                                        color: AppThemes.color9,
                                        size: 12.0, // Custom arrow size
                                      )
                                  ),
                                ],
                              ),
                            )
                          ],
                        ),
                      );
                    }
                  ),
                ),
              ],
            ),
          ),
        )
      ],
    );
  }

  Widget otherOptionView() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.only(left:16,right:16.0,top:25.0,bottom: 10.0),
                child: RText(
                  text: "Other options",
                  style: TextStyleTypography.typoNormalStyle14.copyWith(
                      fontWeight: FontWeight.w500,
                      fontSize: 13,
                      color: AppThemes.color9,
                  ),
                ),
              ),
            ],
          ),
        ),
        Container(
          width: double.infinity,
          decoration: BoxDecoration(
            color: AppThemes.color5,
            borderRadius: BorderRadius.circular(0),
          ),
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.only(left:14,right:16.0,top:12.0,bottom: 14.0),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(top:2.0),
                        child: ValueListenableBuilder<bool>(
                          valueListenable: otherOptionSwitch,
                          builder: (context, value, child) {
                            return RSwitch(
                              height: 15,
                              width: 29,
                              value: value,
                              activeTrackColor: AppThemes.appBlueColor,
                              inactiveTrackColor: AppThemes.color4,
                              activeColor: AppThemes.notificationCountColor,
                              inactiveThumbColor: AppThemes.notificationCountColor,
                              onChanged: (bool newValue) {
                                otherOptionSwitch.value = newValue;
                              },
                            );
                          },
                        ),
                      ),
                      SizedBox(width: 10.0,),
                      Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          RText(
                            text: "Enable foreign key checks",
                            style: TextStyleTypography.typoNormalStyle14.copyWith(
                                fontWeight: FontWeight.w400,
                                fontSize: 14,
                                color: AppThemes.color9
                            ),
                          ),
                        ],
                      )
                    ],
                  ),
                ),
              ],
            ),
          ),
        )
      ],
    );
  }

  Widget formatView() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.only(left:16,right:16.0,top:25.0,bottom: 10.0),
                child: RText(
                  text: "Format:",
                  style: TextStyleTypography.typoNormalStyle14.copyWith(
                      fontWeight: FontWeight.w500,
                      fontSize: 13,
                      color: AppThemes.color9
                  ),
                ),
              ),
            ],
          ),
        ),
        Container(
          width: (MediaQuery.sizeOf(context).width-leftPanelWidth.value-32)/2,
          padding: const EdgeInsets.only(left: 16.0,bottom: 15.0),
          child: RPopupMenuButton(
            tooltip: "",
            constraints: BoxConstraints.tightFor(width: (MediaQuery.sizeOf(context).width-leftPanelWidth.value-64)/2),
            padding: EdgeInsets.zero,
            backgroundColor: AppThemes.canvasBg,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(4.0),
              side: BorderSide(
                color: AppThemes.color4, width: 0.8,
              ),
            ),
            children: List.generate(formatSets.length, (idx) {
              final item = formatSets[idx];
              return ValueListenableBuilder<String>(
                  valueListenable: selectedFormatSetsList,
                  builder: (context, _selectedFormatSetsList, child) {
                    final isSelected = item == _selectedFormatSetsList;
                    return Container(
                      width: double.infinity,
                      color: isSelected ? AppThemes.color7 : ColorConstants.transparent,
                      padding: const EdgeInsets.symmetric(vertical: 5, horizontal: 10),
                      child: ScrollConfiguration(
                        behavior: MyCustomScrollBehavior(),
                        child: SingleChildScrollView(
                          scrollDirection: Axis.horizontal,
                          child: Row(
                            children: [
                              Text(
                                item,
                                style: TextStyle(
                                    fontSize: 10,
                                    fontWeight: FontWeight.w400,
                                    color: AppThemes.color9
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  }
              );
            }),
            onTap: List.generate(formatSets.length, (selectedIndex) {
              final item = formatSets[selectedIndex];
              return () {
                _formatController.text=item;
                selectedFormatSetsList.value= item;
              };
            }),
            child: HoverBuilder(
                builder: (isHovered) {
                  return IgnorePointer(
                      ignoring: true,
                      child: RInputText(
                        readOnly: true,
                        maxLines: 1,
                        isDense: true,
                        controller:_formatController,
                        labelText: '',
                        isEndContainerShow: true,
                        height: 30,
                        width: MediaQuery.of(context).size.width-leftPanelWidth.value-37.5,
                        isValidationRequired: false,
                        contentPadding: const EdgeInsets.only(
                            left: 10.0, top: 4.0, right: 0, bottom: 4),
                        enabled: true,
                        color: AppThemes.color9,
                        cursorColor: AppThemes.color9,
                        bgColor: AppThemes.canvasBg,
                        textFieldDecorationFilled:true,
                        hintTextColor: AppThemes.color8,
                        borderColor:  isHovered? AppThemes.blueHoverColor : ColorConstants.transparent,
                        focusColor: AppThemes.color4,
                        borderType: BorderType.Default,
                        isSetting: true,
                        fontSize: 14,
                        verticalGap: 14,
                        cornerRadius: 4,
                        hintTextString: "",
                        borderWidth: 1,
                        fontWeight: FontWeight.w400,
                        inputType: InputType.Text,
                        isDropDownShow: true,
                        inputTextSuffixShow: false,
                        suffixBoxContraints: const BoxConstraints(minWidth: 16, minHeight: 30),
                        suffixIcon: Padding(
                          padding: EdgeInsets.only(left: 0.0, right: 10.0),
                          child: InkWell(
                            onTap:(){

                            },
                            child: RSVGIcon(
                              imageName: "arrow_down",
                              imagePath: "svg",
                              height: 16.0,
                              width: 16.0,
                              color:AppThemes.color9,
                            ),
                          ),
                        ),
                        onChange: (val) {

                        },
                        onTab: (){

                        },
                      )
                  );
                }
            ),
          ),
        ),
      ],
    );
  }

  Widget formalSpecificview() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.only(left:16,right:16.0,top:25.0,bottom: 10.0),
                child: RText(
                  text: "Formal - specific options:",
                  style: TextStyleTypography.typoNormalStyle14.copyWith(
                      fontWeight: FontWeight.w500,
                      fontSize: 13,
                      color: AppThemes.color9
                  ),
                ),
              ),
            ],
          ),
        ),
        Container(
          width: double.infinity,
          decoration: BoxDecoration(
            color: AppThemes.color5,
            borderRadius: BorderRadius.circular(0),
          ),
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.only(left:16,right:16.0,top:14.0),
                  child: RText(
                    text: "SQL compatibility mode:",
                    style: TextStyleTypography.typoNormalStyle14.copyWith(
                      fontWeight: FontWeight.w400,
                      fontSize: 13,
                      color: AppThemes.color8
                    ),
                  ),
                ),
                Container(
                  width: (MediaQuery.sizeOf(context).width-leftPanelWidth.value-32)/2,
                  padding: const EdgeInsets.only(left:16.0,top:12.0),
                  child: RPopupMenuButton(
                    tooltip: "",
                    constraints: BoxConstraints.tightFor(width: (MediaQuery.sizeOf(context).width-leftPanelWidth.value-64)/2),
                    padding: EdgeInsets.zero,
                    backgroundColor: AppThemes.canvasBg,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(4.0),
                      side: BorderSide(
                        color: AppThemes.color4, width: 0.8,
                      ),
                    ),
                    children: List.generate(formatCompatibility.length, (idx) {
                      final item = formatCompatibility[idx];
                      return ValueListenableBuilder<String>(
                          valueListenable: selectedFormatCompatibilityList,
                          builder: (context, _selectedFormatCompatibilityList, child) {
                            final isSelected = item == _selectedFormatCompatibilityList;
                          return Container(
                            width: double.infinity,
                            color: isSelected ? AppThemes.color7 : ColorConstants.transparent,
                            padding: const EdgeInsets.symmetric(vertical: 5, horizontal: 10),
                            child: ScrollConfiguration(
                              behavior: MyCustomScrollBehavior(),
                              child: SingleChildScrollView(
                                scrollDirection: Axis.horizontal,
                                child: Row(
                                  children: [
                                    Text(
                                      item,
                                      style: TextStyle(
                                          fontSize: 10,
                                          fontWeight: FontWeight.w400,
                                          color: AppThemes.color9
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          );
                        }
                      );
                    }),
                    onTap: List.generate(formatCompatibility.length, (selectedIndex) {
                      final item = formatCompatibility[selectedIndex];
                      return () {
                        _formatCompatibilityController.text = item;
                        selectedFormatCompatibilityList.value=item;

                      };
                    }),
                    child: HoverBuilder(
                      builder: (isHovered) {
                        return IgnorePointer(
                            ignoring: true,
                            child: RInputText(
                              readOnly: true,
                              isDense: true,
                              maxLines: 1,
                              controller: _formatCompatibilityController,
                              labelText: '',
                              isEndContainerShow: true,
                              height: 30,
                              isValidationRequired: false,
                              contentPadding: const EdgeInsets.only(
                                  left: 10.0, top: 4.0, right: 0, bottom: 4),
                              enabled: true,
                              textColor: AppThemes.color9,
                              cursorColor: AppThemes.color9,
                              bgColor: AppThemes.canvasBg,
                              textFieldDecorationFilled:true,
                              hintTextColor: AppThemes.color8,
                              borderColor: isHovered? AppThemes.blueHoverColor :  ColorConstants.transparent,
                              borderType: BorderType.Default,
                              isSetting: true,
                              fontSize: 14,
                              verticalGap: 14,
                              cornerRadius: 4,
                              hintTextString: "",
                              borderWidth: 1,
                              fontWeight: FontWeight.w400,
                              inputType: InputType.Text,
                              isDropDownShow: true,
                              inputTextSuffixShow: false,
                              suffixBoxContraints: const BoxConstraints(minWidth: 16, minHeight: 30),
                              suffixIcon: Padding(
                                padding: EdgeInsets.only(left: 0.0, right: 10.0),
                                child: InkWell(
                                  onTap:(){

                                  },
                                  child: RSVGIcon(
                                    imageName: "arrow_down",
                                    imagePath: "svg",
                                    height: 16.0,
                                    width: 16.0,
                                    color: AppThemes.color9,
                                  ),
                                ),
                              ),
                              onChange: (val) {

                              },
                              onTab: (){

                              },
                            )
                        );
                      }
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(left:14,right:16.0,top:18.0, bottom: 14.0),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(top:2.0),
                        child: ValueListenableBuilder<bool>(
                          valueListenable: formalOptionSwitch,
                          builder: (context, value, child) {
                            return RSwitch(
                              height: 15,
                              width: 29,
                              value: value,
                              activeTrackColor: AppThemes.appBlueColor,
                              inactiveTrackColor: AppThemes.color4,
                              activeColor: AppThemes.notificationCountColor,
                              inactiveThumbColor: AppThemes.notificationCountColor,
                              onChanged: (bool newValue) {
                                formalOptionSwitch.value = newValue;
                              },
                            );
                          },
                        ),
                      ),
                      SizedBox(width: 10.0,),
                      Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          RText(
                            text: "Do not use AUTO_INCREMENT for Zero values",
                            style: TextStyleTypography.typoNormalStyle14.copyWith(
                                fontWeight: FontWeight.w400,
                                fontSize: 14,
                                color: AppThemes.color9
                            ),
                          ),
                        ],
                      )
                    ],
                  ),
                ),
              ],
            ),
          ),
        )
      ],
    );
  }

  void _handleSelectedFile(PlatformFile file) {
    if (file.size <= 300 * 1024 * 1024) { // 300MB
      selectedFile.value = file;
      _fileUploadController.text = file.name;
    } else {
      showToastMessage(context, false,"File size should be less than 300MB");
    }
  }

  Future<void> _pickFile() async {
    print("_pickFile");
    FilePickerResult? result = await FilePicker.platform.pickFiles(
      withData: true, // get bytes
      type: FileType.custom,
      allowedExtensions: ['sql', 'zip', 'gz', 'bz2'],
    );
    if (result != null && result.files.isNotEmpty) {
      _handleSelectedFile(result.files.first);
    }
  }

}





