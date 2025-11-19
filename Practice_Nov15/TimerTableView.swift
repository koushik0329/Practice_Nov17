//
//  TimerTableView.swift
//  Practice_Nov15
//
//  Created by Koushik Reddy Kambham on 11/15/25.
//
import UIKit

struct TimerModel {
    var count : Int = 0
    var isPaused : Bool = false
}

class TimerTableView : UIViewController, UITableViewDelegate, UITableViewDataSource {
    
//    var timerDataArray : [TimerModel] = Array(repeating: TimerModel(), count: 40)
    var timerDataArray : [TimerModel] = (1...40).map {TimerModel(count: $0)}
    var timer : Timer?
    
    var tableView : UITableView = {
        let tableView = UITableView()
        tableView.translatesAutoresizingMaskIntoConstraints = false
        tableView.register(UITableViewCell.self, forCellReuseIdentifier: "cell")
        return tableView
    }()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        timer =  Timer.scheduledTimer(timeInterval: 1, target: self, selector: #selector(fireTimer), userInfo: nil, repeats: true)
    }
    
    func setupUI() {
        tableView.dataSource = self
        tableView.delegate = self
        view.addSubview(tableView)
        
        NSLayoutConstraint.activate([
            tableView.topAnchor.constraint(equalTo: view.topAnchor),
            tableView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            tableView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            tableView.bottomAnchor.constraint(equalTo: view.bottomAnchor)
        ])
    }
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        timerDataArray.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "cell", for: indexPath)
//        cell.textLabel?.text = "Cell \(timerDataArray[indexPath.row].count)"
        cell.textLabel?.text = NSLocalizedString("Cell", comment: "\(timerDataArray[indexPath.row].count)")
        cell.textLabel?.textAlignment = .center
        return cell
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        timerDataArray[indexPath.row].isPaused.toggle()
        tableView.reloadRows(at: [indexPath], with: .none)
    }
    
    @objc func fireTimer() {
        guard let visibleIndexPaths = tableView.indexPathsForVisibleRows else {
            return
        }
        for indexPath in visibleIndexPaths {
            if !timerDataArray[indexPath.row].isPaused {
                timerDataArray[indexPath.row].count += 1
            }
        }
        tableView.reloadRows(at: visibleIndexPaths, with: .none)
    }
}
