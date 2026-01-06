//
//  CoursesViewController.swift
//  15_10_2025_Tabbar_Demo
//
//  Created by Vishal Jagtap on 05/01/26.
//

import UIKit

class CoursesViewController: UIViewController {

    @IBOutlet weak var coursesTableView: UITableView!
    
    var courses = [
        Course(courseId: 10234, courseName: "Android Development", courseDurationInHours: 160, courseDescription: "Android Application Development", coursePrice: 38000.00),
        Course(courseId: 10235, courseName: "iOS Development", courseDurationInHours: 140, courseDescription: "iOS Application Development", coursePrice: 34000.00),
        Course(courseId: 12205, courseName: "Java Full Stack", courseDurationInHours: 200, courseDescription: "Java Full Stack", coursePrice: 45000.00),
        Course(courseId: 10342, courseName: "MERN Stack", courseDurationInHours: 200, courseDescription: "Web Full Stack", coursePrice: 42000.00)
    ]
    
    let reuseIdentifierForCourseTableViewCell = "CourseTableViewCell"
    let reuseIdentifierForCourseDetailsViewController = "CourseDetailsViewController"
    
    override func viewDidLoad() {
        super.viewDidLoad()
        coursesTableView.dataSource = self
        coursesTableView.delegate = self
        registerTableViewCell()
    }
    
    func registerTableViewCell(){
        let uiNib = UINib(nibName: reuseIdentifierForCourseTableViewCell, bundle: nil)
        self.coursesTableView.register(uiNib, forCellReuseIdentifier: reuseIdentifierForCourseTableViewCell)
    }
}

extension CoursesViewController : UITableViewDataSource{
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return courses.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let courseTableViewCell = self.coursesTableView.dequeueReusableCell(withIdentifier: reuseIdentifierForCourseTableViewCell, for: indexPath) as? CourseTableViewCell
        courseTableViewCell?.courseIdLabel.text = String(courses[indexPath.row].courseId)
        courseTableViewCell?.courseNameLabel.text = courses[indexPath.row].courseName
        courseTableViewCell?.courseDurationLabel.text = String(courses[indexPath.row].courseDurationInHours)
        courseTableViewCell?.courseDescriptionLabel.text = courses[indexPath.row].courseDescription
        
        return courseTableViewCell ?? UITableViewCell()
    }
}

extension CoursesViewController : UITableViewDelegate{
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 105.0
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        let courseDetailsViewController = self.storyboard?.instantiateViewController(identifier: reuseIdentifierForCourseDetailsViewController) as? CourseDetailsViewController
        
        let selectedCourse = Course(
            courseId: courses[indexPath.row].courseId,
            courseName: courses[indexPath.row].courseName,
            courseDurationInHours: courses[indexPath.row].courseDurationInHours,
            courseDescription: courses[indexPath.row].courseDescription,
            coursePrice: courses[indexPath.row].coursePrice)
        courseDetailsViewController?.courseDetailsContainer = selectedCourse
        navigationController?.pushViewController(courseDetailsViewController!, animated: true)
    }
}
