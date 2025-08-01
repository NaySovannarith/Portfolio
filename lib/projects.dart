class ProjectsURL {
  final String title;
  final String description;
  final String imageUrl;
  final String? link;

  ProjectsURL({
    required this.title,
    required this.description,
    required this.imageUrl,
    this.link,
  });
}

List<ProjectsURL> ProjectsURLList = [
  ProjectsURL(
    title: "PET CARE",
    description:
        "This is a pet care application that helps users manage their pets' health and activities.",
    imageUrl: "assets/Pet_care.png",
    link: "https://github.com/NaySovannarith/PET-CARE",
  ),
  ProjectsURL(
    title: "QR code",
    description:
        "A QR code generator and scanner application that allows users to create and read QR codes.",
    imageUrl: "assets/QR_Code.png",
    link: "https://github.com/NaySovannarith/QR_CODE",
  ),
  ProjectsURL(
    title: "Tech Compare",
    description:
        "A web application that allows users to compare different technology products.",
    imageUrl: "assets/image.png",
    link: "https://github.com/NaySovannarith/Tech-Compare",
  ),
  ProjectsURL(
    title: "E-commerce Platform",
    description:
        "An e-commerce web application that provides a platform for buying and selling products.",
    imageUrl: "assets/Shop.png",
    link: "https://github.com/Chankiry/EcommerceWeb",
  ),
  ProjectsURL(
    title: "Kquiz",
    description:
        "A quiz application that allows users to take quizzes on various topics.",
    imageUrl: "assets/Quiz.png",
    link: "https://github.com/chhenlida/Kquiz",
  ),
];
