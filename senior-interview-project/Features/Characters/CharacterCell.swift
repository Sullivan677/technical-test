import RxSwift
import UIKit

/// Table view cell displaying a character (avatar, name, subtitle, status).
///
/// Layout is fully programmatic (no storyboard/XIB), consistent with the
/// codebase. The avatar is loaded lazily and cancelled on reuse.
final class CharacterCell: UITableViewCell {
    static let reuseID = "CharacterCell"

    private let avatarImageView = UIImageView()
    private let nameLabel = UILabel()
    private let subtitleLabel = UILabel()
    private let statusLabel = UILabel()
    private let favoriteImageView = UIImageView()
    private var disposeBag = DisposeBag()

    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        setupLayout()
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    override func prepareForReuse() {
        super.prepareForReuse()
        disposeBag = DisposeBag()
        avatarImageView.image = nil
    }

    func configure(with viewModel: CharacterCellViewModel) {
        nameLabel.text = viewModel.name
        subtitleLabel.text = viewModel.subtitle
        statusLabel.text = viewModel.statusText
        statusLabel.textColor = viewModel.statusColor
        favoriteImageView.isHidden = !viewModel.isFavorite

        guard let url = viewModel.imageURL else { return }
        viewModel
            .loadImage(url)
            .observe(on: MainScheduler.instance)
            .subscribe(onSuccess: { [weak self] image in
                self?.avatarImageView.image = image
            })
            .disposed(by: disposeBag)
    }

    private func setupLayout() {
        accessoryType = .disclosureIndicator

        avatarImageView.contentMode = .scaleAspectFill
        avatarImageView.clipsToBounds = true
        avatarImageView.layer.cornerRadius = 28
        avatarImageView.backgroundColor = .secondarySystemBackground
        avatarImageView.setContentHuggingPriority(.required, for: .horizontal)

        nameLabel.font = .preferredFont(forTextStyle: .headline)
        nameLabel.numberOfLines = 2

        subtitleLabel.font = .preferredFont(forTextStyle: .subheadline)
        subtitleLabel.textColor = .secondaryLabel

        statusLabel.font = .preferredFont(forTextStyle: .caption1)

        favoriteImageView.image = UIImage(systemName: "heart.fill")
        favoriteImageView.tintColor = .systemRed
        favoriteImageView.contentMode = .scaleAspectFit
        favoriteImageView.isHidden = true
        favoriteImageView.setContentHuggingPriority(.required, for: .horizontal)

        let textStack = UIStackView(arrangedSubviews: [nameLabel, subtitleLabel, statusLabel])
        textStack.axis = .vertical
        textStack.spacing = 2

        let hStack = UIStackView(arrangedSubviews: [avatarImageView, textStack, favoriteImageView])
        hStack.axis = .horizontal
        hStack.spacing = 12
        hStack.alignment = .center
        hStack.translatesAutoresizingMaskIntoConstraints = false
        contentView.addSubview(hStack)

        NSLayoutConstraint.activate([
            avatarImageView.widthAnchor.constraint(equalToConstant: 56),
            avatarImageView.heightAnchor.constraint(equalToConstant: 56),

            hStack.leadingAnchor.constraint(equalTo: contentView.layoutMarginsGuide.leadingAnchor),
            hStack.trailingAnchor.constraint(equalTo: contentView.layoutMarginsGuide.trailingAnchor),
            hStack.topAnchor.constraint(equalTo: contentView.layoutMarginsGuide.topAnchor),
            hStack.bottomAnchor.constraint(equalTo: contentView.layoutMarginsGuide.bottomAnchor)
        ])
    }
}
