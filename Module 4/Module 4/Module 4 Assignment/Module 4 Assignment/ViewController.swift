
import UIKit

class ViewController: UIViewController {


    let moodLabel = UILabel()
    let moodSlider = UISlider()
    let datePicker = UIDatePicker()
    let saveButton = UIButton(type: .system)
    let savedEntryLabel = UILabel()


    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .systemBackground
        setupUI()
        updateMoodLabel()
    }


    func setupUI() {
        moodLabel.font = .systemFont(ofSize: 24)
        moodLabel.textAlignment = .center

        moodSlider.minimumValue = 0
        moodSlider.maximumValue = 100
        moodSlider.addTarget(self, action: #selector(sliderChanged), for: .valueChanged)

        datePicker.datePickerMode = .date
        datePicker.preferredDatePickerStyle = .compact

        saveButton.setTitle("Save Mood", for: .normal)
        saveButton.titleLabel?.font = .systemFont(ofSize: 18, weight: .bold)
        saveButton.addTarget(self, action: #selector(saveMood), for: .touchUpInside)

        savedEntryLabel.textAlignment = .center
        savedEntryLabel.numberOfLines = 0
        savedEntryLabel.font = .systemFont(ofSize: 18)

        let stackView = UIStackView(arrangedSubviews: [
            moodLabel,
            moodSlider,
            datePicker,
            saveButton,
            savedEntryLabel
        ])

        stackView.axis = .vertical
        stackView.spacing = 20
        stackView.translatesAutoresizingMaskIntoConstraints = false

        view.addSubview(stackView)

        NSLayoutConstraint.activate([
            stackView.leadingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.leadingAnchor, constant: 20),
            stackView.trailingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.trailingAnchor, constant: -20),
            stackView.centerYAnchor.constraint(equalTo: view.centerYAnchor)
        ])
    }


    @objc func sliderChanged() {
        updateMoodLabel()
    }

    func updateMoodLabel() {
        let value = Int(moodSlider.value)

        switch value {
        case 0...20:
            moodLabel.text = "Very Sad 😢"
        case 21...40:
            moodLabel.text = "Sad 🙁"
        case 41...60:
            moodLabel.text = "Neutral 😐"
        case 61...80:
            moodLabel.text = "Happy 🙂"
        default:
            moodLabel.text = "Very Happy 😄"
        }
    }


    @objc func saveMood() {
        let formatter = DateFormatter()
        formatter.dateStyle = .medium

        let dateString = formatter.string(from: datePicker.date)
        let moodText = moodLabel.text ?? ""

        savedEntryLabel.text = "On \(dateString), you felt \(moodText)"
    }
}
