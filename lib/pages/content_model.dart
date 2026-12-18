class UnbordingContent {
  String ?image;
  String title;
  String discription;
  String ?video;

  UnbordingContent({this.image,required this.title, required this.discription, this.video});
}

List<UnbordingContent> contents = [
  UnbordingContent(
    title: 'See Uniquely, Be independent',
    image: 'images/quality.svg',
    discription: "simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the "
    "industry's standard dummy text ever since the 1500s, "
    "when an unknown printer took a galley of type and scrambled it "
  ),
  UnbordingContent(
    title: 'Tutorial',
    image: '',
    discription: "simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the "
    "industry's standard dummy text ever since the 1500s, "
    "when an unknown printer took a galley of type and scrambled it "
  ),
  UnbordingContent(
    title: 'Reward surprises',
    image: 'images/reward.svg',
    discription: "simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the "
    "industry's standard dummy text ever since the 1500s, "
    "when an unknown printer took a galley of type and scrambled it "
  ),
];