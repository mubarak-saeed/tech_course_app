import 'package:flutter/material.dart';
import '/models/course.dart';
import '/helper/constants.dart';
import 'custom_button.dart';
import '/database/sql_helper.dart';

class CourseCard extends StatefulWidget {
  const CourseCard({
    super.key,
    required this.courseModel,
    required this.onPressed,
    this.onFavoriteChanged,
  });
  final CourseModel courseModel;
  final VoidCallback onPressed;
  // optional callback to notify parent when favorite status changes
  final void Function(bool isFav)? onFavoriteChanged;
  @override
  State<CourseCard> createState() => _CourseCardState();
}

class _CourseCardState extends State<CourseCard> {
  bool isSelectedFav = false;
  bool isSelectedLike = false;

  @override
  void initState() {
    super.initState();
    _initFavorite();
  }

  Future<void> _initFavorite() async {
    try {
      final sql = SQLHelper.instance;
      final fav = await sql.isFavorite(widget.courseModel.id);
      setState(() {
        isSelectedFav = fav;
      });
    } catch (e) {
      // ignore
    }
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      margin: EdgeInsets.all(4),
      child: Column(
        children: [
          SizedBox(
            height: 120,
            width: double.infinity,
            child: Image.network(
              '${kImageUrl}courses/${widget.courseModel.coverImage}',
              fit: BoxFit.fill,
            ),
          ),
          Container(
            height: 85,
            width: double.infinity,
            padding: EdgeInsets.symmetric(horizontal: 5),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Text(
                  widget.courseModel.title,
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    // overflow: TextOverflow.ellipsis,
                  ),
                ),
                Text('المدرب: ${widget.courseModel.instructor.name}'),
              ],
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              // SizedBox(
              //   width: 40,
              //   child: IconButton(
              //     isSelected: isSelectedLike,
              //     onPressed: () {
              //       setState(() {
              //         isSelectedLike = !isSelectedLike;
              //       });
              //     },
              //     icon: isSelectedLike
              //         ? Icon(Icons.thumb_up_alt, color: kPrimaryColor)
              //         : Icon(Icons.thumb_up_off_alt, color: kPrimaryColor),
              //   ),
              // ),
              SizedBox(
                height: 25,
                child: CustomButton(
                  text: 'التفاصيل',
                  onPressed: widget.onPressed,
                ),
              ),

              IconButton(
                icon: Icon(
                  isSelectedFav ? Icons.favorite : Icons.favorite_border,
                  color: kPrimaryColor,
                ),
                onPressed: () async {
                  setState(() {
                    isSelectedFav = !isSelectedFav;
                  });
                  try {
                    final sql = SQLHelper.instance;
                    if (isSelectedFav) {
                      await sql.addFavorite(
                        courseId: widget.courseModel.id,
                        courseJson: widget.courseModel.toJsonString(),
                      );
                    } else {
                      await sql.removeFavorite(widget.courseModel.id);
                    }
                    if (widget.onFavoriteChanged != null) {
                      widget.onFavoriteChanged!(isSelectedFav);
                    }
                  } catch (e) {
                    // ignore db errors for now; restore state
                    setState(() => isSelectedFav = !isSelectedFav);
                  }
                },
              ),
            ],
          ),
        ],
      ),
    );
  }
}
