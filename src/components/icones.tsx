// Ícones do site e da gestão: Phosphor, traço fino (light). Os nomes são os que as telas já usavam,
// então trocar o desenho de um ícone é só mudar aqui.
import type { Icon, IconProps } from "@phosphor-icons/react";
import {
  ArrowCounterClockwise,
  ArrowDown as PhArrowDown,
  ArrowLeft as PhArrowLeft,
  ArrowRight as PhArrowRight,
  ArrowSquareOut,
  ArrowUp as PhArrowUp,
  Camera as PhCamera,
  CaretDown,
  CaretLeft,
  CaretRight,
  ChatCircleText,
  Check as PhCheck,
  CheckCircle,
  CheckSquare as PhCheckSquare,
  CircleNotch,
  Copy as PhCopy,
  DeviceMobile,
  DownloadSimple,
  EnvelopeSimple,
  Eye as PhEye,
  EyeSlash,
  Fingerprint as PhFingerprint,
  GearSix,
  House as PhHouse,
  ImageSquare,
  InstagramLogo,
  List,
  MagnifyingGlass,
  MapPin as PhMapPin,
  Minus as PhMinus,
  Package as PhPackage,
  Plus as PhPlus,
  Prohibit,
  Receipt,
  SealPercent,
  ShareNetwork,
  ShoppingBag as PhShoppingBag,
  SignOut,
  SlidersHorizontal as PhSliders,
  SquaresFour,
  Star as PhStar,
  Trash,
  X as PhX,
} from "@phosphor-icons/react/ssr";

type Props = IconProps & { strokeWidth?: number };

function fino(Desenho: Icon, peso: IconProps["weight"] = "light") {
  function Icone({ strokeWidth: _s, ...props }: Props) {
    void _s;
    return <Desenho weight={peso} aria-hidden {...props} />;
  }
  return Icone;
}

export const ArrowDown = fino(PhArrowDown);
export const ArrowLeft = fino(PhArrowLeft);
export const ArrowRight = fino(PhArrowRight);
export const ArrowUp = fino(PhArrowUp);
export const BadgePercent = fino(SealPercent);
export const Camera = fino(PhCamera);
export const Check = fino(PhCheck, "regular");
export const CheckSquare = fino(PhCheckSquare);
export const ChevronDown = fino(CaretDown);
export const ChevronLeft = fino(CaretLeft);
export const ChevronRight = fino(CaretRight);
export const Copy = fino(PhCopy);
export const Download = fino(DownloadSimple);
export const ExternalLink = fino(ArrowSquareOut);
export const Eye = fino(PhEye);
export const EyeOff = fino(EyeSlash);
export const Fingerprint = fino(PhFingerprint);
export const House = fino(PhHouse);
export const ImagePlus = fino(ImageSquare);
export const Instagram = fino(InstagramLogo);
export const LayoutGrid = fino(SquaresFour);
export const Loader2 = fino(CircleNotch, "regular");
export const LogOut = fino(SignOut);
export const Mail = fino(EnvelopeSimple);
export const MapPin = fino(PhMapPin);
export const Menu = fino(List);
export const MessageCircleQuestion = fino(ChatCircleText);
export const Minus = fino(PhMinus);
export const Package = fino(PhPackage);
export const PackageCheck = fino(CheckCircle);
export const PackageX = fino(Prohibit);
export const Plus = fino(PhPlus, "regular");
export const ReceiptText = fino(Receipt);
export const RotateCcw = fino(ArrowCounterClockwise);
export const Search = fino(MagnifyingGlass);
export const Settings = fino(GearSix);
export const Share2 = fino(ShareNetwork);
export const ShoppingBag = fino(PhShoppingBag);
export const SlidersHorizontal = fino(PhSliders);
export const Smartphone = fino(DeviceMobile);
export const Star = fino(PhStar);
export const Trash2 = fino(Trash);
export const X = fino(PhX);
