//
//  CourseDetailsViewController.swift
//  15_10_2025_Tabbar_Demo
//
//  Created by Vishal Jagtap on 06/01/26.
//

import UIKit

class CourseDetailsViewController: UIViewController {
    
    @IBOutlet weak var courseIdLabel: UILabel!
    @IBOutlet weak var courseNameLabel: UILabel!
    @IBOutlet weak var couseDurationLabel: UILabel!
    @IBOutlet weak var courseFeesLabel: UILabel!
    var courseDetailsContainer : Course?
    
    override func viewDidLoad() {
        super.viewDidLoad()

        extractAndBindData()
    }
    
    func extractAndBindData(){
        self.courseIdLabel.text = "\(String(describing: courseDetailsContainer!.courseId))"
        self.courseNameLabel.text = courseDetailsContainer!.courseName
        self.couseDurationLabel.text = "\(String(describing:courseDetailsContainer!.courseDurationInHours))"
        self.courseFeesLabel.text = "\(String(describing:courseDetailsContainer!.coursePrice))"
    }
}
