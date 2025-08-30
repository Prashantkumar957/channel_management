import 'package:flutter/material.dart';

// ENUMS for new features
enum DistributionViewType {
  separateScreens,
  verticalLayout,
  horizontalLayout,
}

enum OfferingType { product, service, job, ticket, realEstate }

enum PricingType { free, paid }

enum CampaignType { manual, scheduled, aiRecommended }

enum CampaignStatus { draft, scheduled, active, completed, cancelled }

enum PackageType { productPost, jobPost, combo }

// --- CORE MODELS ---

class Product {
  final String id;
  final String name;
  final String description;
  final String image;
  final String category;
  final List<String> collaterals;
  final double basePrice;
  final Color primaryColor;
  final Color secondaryColor;
  final List<String> sizes;
  final String brand;
  bool hasRequiredCollateral;

  Product({
    required this.id,
    required this.name,
    required this.description,
    required this.image,
    required this.category,
    required this.collaterals,
    required this.basePrice,
    required this.primaryColor,
    required this.secondaryColor,
    required this.sizes,
    required this.brand,
    this.hasRequiredCollateral = false,
  });
}

class Offering {
  final String id;
  final String name;
  final String description;
  final String imageUrl; // Replaces emoji
  final OfferingType type;
  final double price;
  final String category;
  final String subCategory;
  final List<String> labels; // e.g., 'Featured', 'Sponsored'
  bool hasRequiredCollateral;

  Offering({
    required this.id,
    required this.name,
    required this.description,
    required this.imageUrl,
    required this.type,
    required this.price,
    required this.category,
    required this.subCategory,
    required this.labels,
    required this.hasRequiredCollateral,
  });
}

class MemberDemographics {
  final int women;
  final int men;
  final int kids;
  final int others;

  MemberDemographics({
    required this.women,
    required this.men,
    required this.kids,
    required this.others,
  });
}

class Package {
  final String id;
  final String name;
  final PackageType type;
  final double cost;
  final String description;

  Package({
    required this.id,
    required this.name,
    required this.type,
    required this.cost,
    required this.description,
  });
}

class Channel {
  final String id;
  final String name;
  final String platform; // e.g., 'WhatsApp', 'LinkedIn'
  final String logoUrl;
  final String bannerUrl;
  final String title;
  final String category;
  final String description;
  final int totalMembers;
  final int members;
  final String demography; // e.g., 'Women, Kids'
  final String geography; // e.g., 'Delhi', 'India'
  final String channelLink;
  final double pricePerPost;
  final IconData icon;
  final Color color;
  final bool isVerified;
  final PricingType pricingType;
  final String? productId;
  final List<Package> packages;
  final MemberDemographics demographics;
  final double engagement;
  final String type;
  final String location;

  Channel({
    required this.id,
    required this.name,
    required this.platform,
    required this.logoUrl,
    required this.bannerUrl,
    required this.title,
    required this.category,
    required this.description,
    required this.totalMembers,
    required this.members,
    required this.demography,
    required this.geography,
    required this.channelLink,
    required this.pricePerPost,
    required this.icon,
    required this.color,
    required this.isVerified,
    required this.pricingType,
    required this.demographics,
    required this.engagement,
    required this.type,
    required this.location,
    this.productId,
    this.packages = const [],
  });
}

class ConfiguredCampaign {
  final Offering offering;
  final Channel channel;
  CampaignType campaignType;
  DateTime? startDate;
  DateTime? endDate;

  ConfiguredCampaign({
    required this.offering,
    required this.channel,
    this.campaignType = CampaignType.manual,
    this.startDate,
    this.endDate,
  });
}

// --- MOCK DATA ---

final List<Offering> mockOfferings = [
  Offering(
    id: 'off_001',
    name: 'Premium Running Shoes',
    description: 'Lightweight running shoes with advanced cushioning for daily runs.',
    imageUrl: 'https://ae01.alicdn.com/kf/Sf25645b522524c2cb6c8202ac476e64dC.jpg',
    type: OfferingType.product,
    price: 8999,
    category: 'Footwear',
    subCategory: 'Running',
    labels: ['Featured'],
    hasRequiredCollateral: true,
  ),
  Offering(
    id: 'off_002',
    name: 'Digital Marketing Course',
    description: 'A complete masterclass covering SEO, SMM, and PPC advertising.',
    imageUrl: 'https://images.unsplash.com/photo-1557426272-fc759fdf7a8d?ixlib=rb-4.0.3&ixid=MnwxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8&auto=format&fit=crop&w=800&q=80',
    type: OfferingType.service,
    price: 4999,
    category: 'Education',
    subCategory: 'Marketing',
    labels: ['Sponsored'],
    hasRequiredCollateral: false,
  ),
  Offering(
    id: 'off_003',
    name: 'Senior Flutter Developer',
    description: 'Looking for an experienced Flutter developer to join our remote team.',
    imageUrl: 'https://images.unsplash.com/photo-1633356122544-f134324a6cee?ixlib=rb-4.0.3&ixid=MnwxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8&auto=format&fit=crop&w=800&q=80',
    type: OfferingType.job,
    price: 0,
    category: 'IT',
    subCategory: 'Mobile Development',
    labels: [],
    hasRequiredCollateral: false,
  ),
];

final List<Channel> mockChannels = [
  Channel(
    id: 'ch_001',
    name: 'Delhi Moms Community',
    platform: 'WhatsApp',
    logoUrl: 'https://i.pravatar.cc/150?img=1',
    bannerUrl: 'https://picsum.photos/800/300',
    title: 'Delhi Moms Community',
    category: 'Lifestyle',
    description: 'Community for mothers in Delhi',
    totalMembers: 250,
    members: 250,
    demography: 'Women',
    geography: 'Delhi',
    channelLink: 'https://wa.me/group',
    pricePerPost: 150,
    icon: Icons.chat,
    color: Colors.green,
    isVerified: true,
    pricingType: PricingType.paid,
    demographics: MemberDemographics(women: 200, men: 30, kids: 15, others: 5),
    engagement: 85.5,
    type: 'WhatsApp',
    location: 'Delhi',
    productId: 'prod_001',
  ),
  Channel(
    id: 'ch_002',
    name: 'Tech Professionals India',
    platform: 'LinkedIn',
    logoUrl: 'https://i.pravatar.cc/150?img=2',
    bannerUrl: 'https://picsum.photos/800/300',
    title: 'Tech Professionals India',
    category: 'Professional',
    description: 'Network for tech professionals',
    totalMembers: 1500,
    members: 1500,
    demography: 'All',
    geography: 'India',
    channelLink: 'https://linkedin.com/groups',
    pricePerPost: 300,
    icon: Icons.work,
    color: Colors.blue,
    isVerified: true,
    pricingType: PricingType.paid,
    demographics: MemberDemographics(women: 600, men: 800, kids: 50, others: 50),
    engagement: 78.2,
    type: 'LinkedIn',
    location: 'India',
    productId: 'prod_002',
  ),
  Channel(
    id: 'ch_003',
    name: 'Youth Fashion Hub',
    platform: 'Instagram',
    logoUrl: 'https://i.pravatar.cc/150?img=3',
    bannerUrl: 'https://picsum.photos/800/300',
    title: 'Youth Fashion Hub',
    category: 'Fashion',
    description: 'Fashion trends for youth',
    totalMembers: 5000,
    members: 5000,
    demography: 'Youth',
    geography: 'India',
    channelLink: 'https://instagram.com/fashionhub',
    pricePerPost: 0,
    icon: Icons.camera_alt,
    color: Colors.purple,
    isVerified: false,
    pricingType: PricingType.free,
    demographics: MemberDemographics(women: 3000, men: 1800, kids: 150, others: 50),
    engagement: 92.1,
    type: 'Instagram',
    location: 'India',
  ),
];
