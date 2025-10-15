//
//  ViewController.swift
//  PracticeUIKit_1
//
//  Created by Nagarjuna Naidu on 13/10/25.
//

import UIKit

class ViewController: UIViewController, UITableViewDelegate, UITableViewDataSource {
    
   private var data: [ProductModel] = []
    @IBOutlet weak var tableView: UITableView!
   

    override func viewDidLoad() {
        super.viewDidLoad()
        tableView.delegate = self
        tableView.dataSource = self
        let nib = UINib(nibName: "HealthTableViewCell", bundle: nil)
        tableView.register(nib,forCellReuseIdentifier: "HealthTableViewCell")
        fetchData()
    }
    func fetchData(){
        NetworkLayer.shared.apiRequest(){ [weak self] data in
           
                self?.data = data
                self?.tableView.reloadData()
            
        }
    }
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return data.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "HealthTableViewCell",for: indexPath) as! HealthTableViewCell
        cell.configure(with: data[indexPath.row])
        return cell
    }
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 150
    }


}

