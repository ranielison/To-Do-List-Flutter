import 'package:flutter/material.dart';
import 'package:to_do_flutter/app/core/theme/app_colors.dart';
import 'package:to_do_flutter/app/core/widgets/default_button.dart';

class NewTaskDialog extends StatefulWidget {
  const NewTaskDialog({super.key});

  @override
  State<NewTaskDialog> createState() => _NewTaskDialogState();
}

class _NewTaskDialogState extends State<NewTaskDialog> {
  final _textController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.transparent,
      insetPadding: const EdgeInsets.all(10),
      child: Material(
        color: Colors.transparent,
        child: Stack(
          alignment: Alignment.center,
          children: <Widget>[
            Container(
              width: double.infinity,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(15),
                color: AppColors.white,
              ),
              margin: const EdgeInsets.symmetric(horizontal: 16),
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    'Digite um titulo para a tarefa',
                    style: TextStyle(
                      color: AppColors.primaryColor,
                      fontSize: 16,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Form(
                    key: _formKey,
                    child: TextFormField(
                      controller: _textController,

                      textCapitalization: TextCapitalization.sentences,
                      validator: (value) {
                        if (value?.isEmpty ?? true) {
                          return '* Campo obrigatório';
                        }

                        return null;
                      },

                      // style: AppTextStyles.subtitle2.copyWith(
                      //   color: AppColors.darkColor,
                      //   fontWeight: FontWeight.w400,
                      // ),
                      decoration: InputDecoration(
                        hintText: 'Título da tarefa',

                        // hintStyle: AppTextStyles.subtitle2.copyWith(
                        //   color: AppColors.gray4,
                        //   fontWeight: FontWeight.w400,
                        // ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  DefaultButton(
                    txtButton: 'Adicionar',
                    onTap: () {
                      if (!_formKey.currentState!.validate()) return;
                      Navigator.of(context).pop(_textController.text);
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
