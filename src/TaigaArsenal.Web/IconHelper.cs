namespace TaigaArsenal.Web;

// маппинг slug категории → название иконки / путь к картинке
// slug — это url-friendly идентификатор категории, например "patrony" или "optika"
public static class IconHelper
{
    // возвращает ключ иконки для компонента ProductIcon, тот уже сам подставляет нужный fa-класс
    public static string GetIcon(string? slug) => slug switch
    {
        "glatkostvol"  => "shotgun",
        "nareznoye"    => "rifle",
        "patrony"      => "ammo",
        "optika"       => "scope",
        "snaryazhenie" => "bag",
        "raskhodniki"  => "oil",
        "misheni"      => "target",
        _              => "default"
    };

    // путь к png-заглушке — использовалось раньше, пока не перешли на fa-иконки
    public static string GetImage(string? slug) => slug switch
    {
        "glatkostvol"  => "/images/products/gun-shotgun.png",
        "nareznoye"    => "/images/products/gun-rifle.png",
        "patrony"      => "/images/products/ammo.png",
        "optika"       => "/images/products/scope.png",
        "snaryazhenie" => "/images/products/bag.png",
        "raskhodniki"  => "/images/products/oil.png",
        "misheni"      => "/images/products/target.png",
        _              => "/images/products/gun-shotgun.png"
    };
}
