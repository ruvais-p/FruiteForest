import 'package:flutter/material.dart';

class TermsAndPolicyPage extends StatelessWidget {
  const TermsAndPolicyPage({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: Text('Terms & Conditions', style: textTheme.displayMedium),
        centerTitle: false,
        elevation: 0,
        backgroundColor: Colors.transparent,
      ),
      body: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        children: [
          // ── Header ──────────────────────────────────────────────────────
          _MetaText('Effective Date: [Insert Date]', textTheme),
          _MetaText('Application Name: FruiteForest', textTheme),
          _MetaText('Version: 1.0', textTheme),
          const SizedBox(height: 8),
          _Body(
            'Please read these Terms & Conditions ("Terms") carefully before using the FruiteForest mobile application ("App", "Service", "Platform"). These Terms constitute a legally binding agreement between you ("User", "you", "your") and FruiteForest ("we", "us", "our", "Company").',
            textTheme,
          ),
          const SizedBox(height: 16),
          _Divider(colorScheme),

          // ── Section 1 ───────────────────────────────────────────────────
          _SectionTitle('1. Introduction', textTheme, colorScheme),
          _Body(
            'Welcome to FruiteForest — a productivity-based mobile application designed to encourage users to build healthy habits, complete meaningful tasks, and contribute positively to the environment. Our platform uniquely blends personal productivity with environmental stewardship, rewarding users for self-improvement while enabling real-world ecological contributions such as tree planting and sustainable agriculture support.',
            textTheme,
          ),
          _Body(
            'By downloading, installing, registering for, or otherwise accessing or using the FruiteForest application, you acknowledge that you have read, understood, and agree to be bound by these Terms & Conditions and our Privacy Policy. These Terms apply to all users of the App, including visitors, registered users, and reward redemption participants.',
            textTheme,
          ),
          _Body(
            'If you do not agree with any part of these Terms, you are expressly prohibited from using the Service and you must immediately discontinue your use of the application and uninstall it from your device. Continued use of the application after any modification to these Terms constitutes your acceptance of the updated Terms.',
            textTheme,
          ),
          _Divider(colorScheme),

          // ── Section 2 ───────────────────────────────────────────────────
          _SectionTitle('2. Nature of the Application', textTheme, colorScheme),
          _Body(
            'FruiteForest is a gamified, reward-based productivity platform. At its core, the application is designed to motivate users to set personal goals, track daily habits, complete tasks, and achieve milestones. In recognition of these efforts, the platform awards users with points ("FruitePoints") that can be accumulated over time and subsequently used for reward redemptions.',
            textTheme,
          ),
          _SubTitle('2.1 Platform Purpose', textTheme),
          _Body(
            'The primary purpose of FruiteForest is to build a community of motivated individuals who contribute to personal growth while indirectly supporting environmental sustainability initiatives. We believe that individual actions, when aggregated, can create meaningful ecological impact.',
            textTheme,
          ),
          _SubTitle('2.2 Reward Categories', textTheme),
          _Body(
            'Users accumulate FruitePoints which may be redeemed for the following reward categories, subject to availability:',
            textTheme,
          ),
          _Bullet(
            'Tree planting initiatives — contribute to reforestation projects managed by verified environmental partners.',
            textTheme,
          ),
          _Bullet(
            'Fruit cartons — receive seasonal fruit boxes sourced from sustainable local farms.',
            textTheme,
          ),
          _Bullet(
            'Eco merchandise — branded sustainable lifestyle products (availability varies by region).',
            textTheme,
          ),
          _Bullet(
            'Partner vouchers — digital discounts from selected eco-friendly brands (added periodically).',
            textTheme,
          ),
          _Body(
            'All rewards listed on the platform are subject to periodic updates, substitutions, and availability constraints. The Company reserves the right to add, modify, or remove reward categories without prior notice.',
            textTheme,
          ),
          _SubTitle('2.3 Non-Commercial Nature of Points', textTheme),
          _Body(
            'FruitePoints are a proprietary loyalty metric created and maintained solely by FruiteForest. They are not a currency, cryptocurrency, financial instrument, or legal tender of any kind. Points hold no real-world monetary value and are strictly for use within the FruiteForest ecosystem.',
            textTheme,
          ),
          _Divider(colorScheme),

          // ── Section 3 ───────────────────────────────────────────────────
          _SectionTitle('3. User Eligibility', textTheme, colorScheme),
          _Body(
            'To use the FruiteForest application and participate in any reward programs offered through the platform, users must meet specific eligibility requirements. These requirements exist to ensure compliance with applicable laws and to maintain the integrity of our platform.',
            textTheme,
          ),
          _SubTitle('3.1 Age Requirements', textTheme),
          _Bullet(
            'Users must be at least 18 years of age to independently register and use the application.',
            textTheme,
          ),
          _Bullet(
            'Users between the ages of 13 and 17 may use the application only with verifiable parental or legal guardian consent and supervision.',
            textTheme,
          ),
          _Bullet(
            'Users under the age of 13 are strictly prohibited from registering or using the application in any capacity.',
            textTheme,
          ),
          _SubTitle('3.2 Registration Requirements', textTheme),
          _Bullet(
            'Users must provide truthful, accurate, current, and complete information at the time of registration.',
            textTheme,
          ),
          _Bullet(
            'Users must maintain and promptly update their account information to keep it accurate and complete.',
            textTheme,
          ),
          _Bullet(
            'Each individual is permitted to hold only one (1) active account. Creating multiple accounts is prohibited and may result in suspension of all associated accounts.',
            textTheme,
          ),
          _Bullet(
            'Users must possess a valid email address that they actively control.',
            textTheme,
          ),
          _SubTitle('3.3 Geographic Restrictions', textTheme),
          _Body(
            'Some features, reward types, or redemption options may not be available in all geographic regions due to local regulations, logistics, or partnership constraints. The Company makes no representation that the Service is appropriate or available for use in all locations.',
            textTheme,
          ),
          _SubTitle('3.4 Account Suspension for Ineligibility', textTheme),
          _Body(
            'The Company reserves the right to verify user eligibility at any time. If a user is found to be ineligible, or if false or misleading information was provided during registration, the Company reserves the right to immediately suspend or permanently delete the account and forfeit any accumulated FruitePoints without notice or compensation.',
            textTheme,
          ),
          _Divider(colorScheme),

          // ── Section 4 ───────────────────────────────────────────────────
          _SectionTitle('4. Points System', textTheme, colorScheme),
          _Body(
            'The FruitePoints system is the backbone of the FruiteForest reward mechanism. Points are earned by users through various in-app activities and are used as the currency for reward redemption. Understanding how points work is essential for all users.',
            textTheme,
          ),
          _SubTitle('4.1 Earning Points', textTheme),
          _Body(
            'Users can earn FruitePoints through the following activities:',
            textTheme,
          ),
          _Bullet(
            'Completing daily tasks and productivity challenges within the app.',
            textTheme,
          ),
          _Bullet(
            'Achieving weekly or monthly personal goals as defined within the platform.',
            textTheme,
          ),
          _Bullet(
            'Maintaining streaks — consecutive days of activity — which may attract bonus multipliers.',
            textTheme,
          ),
          _Bullet(
            'Participating in community challenges and seasonal events.',
            textTheme,
          ),
          _Bullet(
            'Referring new users to the platform (subject to referral program terms).',
            textTheme,
          ),
          _Bullet(
            'Engaging with partner activities or sponsored productivity challenges.',
            textTheme,
          ),
          _SubTitle('4.2 Point Validity & Expiry', textTheme),
          _Bullet(
            'FruitePoints are valid for 12 months from the date they are awarded, unless stated otherwise.',
            textTheme,
          ),
          _Bullet(
            'Unused points that exceed their validity period will expire automatically and cannot be recovered.',
            textTheme,
          ),
          _Bullet(
            'Users will be notified of impending point expiry via in-app notifications where possible.',
            textTheme,
          ),
          _SubTitle('4.3 Point Modifications', textTheme),
          _Body('The Company reserves the right to:', textTheme),
          _Bullet(
            'Adjust the point value assigned to any task, activity, or challenge at any time.',
            textTheme,
          ),
          _Bullet(
            'Introduce, modify, or discontinue bonus point events without prior notice.',
            textTheme,
          ),
          _Bullet(
            'Retroactively deduct points found to have been earned through violation of these Terms.',
            textTheme,
          ),
          _Bullet(
            'Cap the maximum points a user can earn per day, per week, or per event.',
            textTheme,
          ),
          _SubTitle('4.4 No Monetary Value', textTheme),
          _Body(
            'FruitePoints have absolutely no monetary value and cannot be sold, transferred, bartered, gifted, or exchanged for real money or any equivalent financial instrument under any circumstances. Any attempt to commercialize points is a direct violation of these Terms and will result in immediate account termination.',
            textTheme,
          ),
          _Divider(colorScheme),

          // ── Section 5 ───────────────────────────────────────────────────
          _SectionTitle('5. Reward Redemption', textTheme, colorScheme),
          _SubTitle('5.1 General Terms', textTheme),
          _Body(
            'Users who accumulate sufficient FruitePoints may submit requests to redeem those points for eligible rewards. Redemption is subject to the availability of the selected reward, the user\'s geographic eligibility, and other operational factors detailed in these Terms.',
            textTheme,
          ),
          _Bullet(
            'Each redemption requires a minimum point threshold that varies by reward type.',
            textTheme,
          ),
          _Bullet(
            'Points are deducted from the user\'s balance upon submission of a redemption request, not upon delivery.',
            textTheme,
          ),
          _Bullet(
            'Redemption requests are non-reversible once submitted.',
            textTheme,
          ),
          _Bullet(
            'In the event a reward cannot be fulfilled, points may be reinstated at the Company\'s discretion.',
            textTheme,
          ),
          _SubTitle('5.2 Reward Catalog', textTheme),
          _Body(
            'The rewards available in the catalog are curated by the Company and may change at any time. Users should check the in-app reward catalog for the most current listings. Historical catalog items are not guaranteed to remain available permanently.',
            textTheme,
          ),
          _SubTitle('5.3 Limited Availability', textTheme),
          _Body(
            'Reward availability is constrained by numerous factors, including but not limited to:',
            textTheme,
          ),
          _Bullet(
            'Seasonal availability of fruits and agricultural produce.',
            textTheme,
          ),
          _Bullet(
            'Operational capacity of our logistics and fulfillment partners.',
            textTheme,
          ),
          _Bullet(
            'Geographic restrictions — not all rewards are available in all regions.',
            textTheme,
          ),
          _Bullet(
            'Partner agreements — some rewards are tied to specific third-party partnerships that may change.',
            textTheme,
          ),
          _Bullet(
            'Environmental factors — tree planting initiatives are dependent on weather, land availability, and partner NGO capacity.',
            textTheme,
          ),
          _SubTitle('5.4 Redemption Limits', textTheme),
          _Body(
            'The Company may impose per-user redemption limits (e.g., one fruit carton per month) to ensure equitable distribution of rewards across all eligible users. These limits may be modified at any time.',
            textTheme,
          ),
          _Divider(colorScheme),

          // ── Section 6 ───────────────────────────────────────────────────
          _SectionTitle(
            '6. Delivery Policy and Limitations',
            textTheme,
            colorScheme,
          ),
          _Body(
            'Where physical rewards such as fruit cartons are concerned, the Company and its logistics partners will make reasonable efforts to deliver rewards to eligible users who provide accurate delivery information. However, delivery is subject to significant limitations.',
            textTheme,
          ),
          _SubTitle('6.1 User Delivery Responsibilities', textTheme),
          _Bullet(
            'Users must provide a complete, accurate, and valid delivery address at the time of redemption.',
            textTheme,
          ),
          _Bullet(
            'Users must ensure someone is available to receive the delivery or provide alternate instructions.',
            textTheme,
          ),
          _Bullet(
            'FruiteForest is not responsible for failed deliveries due to incorrect or incomplete address information.',
            textTheme,
          ),
          _Bullet(
            'Users must update their delivery address before submitting a redemption request; changes after submission may not be possible.',
            textTheme,
          ),
          _SubTitle('6.2 Delivery Timelines', textTheme),
          _Body(
            'Estimated delivery timelines, where provided, are indicative and not contractually binding. Actual delivery timelines may vary due to logistics complexity, partner capacity, weather events, public holidays, or other unforeseen circumstances.',
            textTheme,
          ),
          _SubTitle('6.3 Delivery Disclaimer', textTheme),
          _Body(
            'Submission of a redemption request represents a user\'s expression of interest in receiving a reward. It does not constitute a contract for delivery. FruiteForest operates on a best-effort, limited-availability model and expressly disclaims any obligation to guarantee the physical delivery of any reward. Factors that may prevent delivery include:',
            textTheme,
          ),
          _Bullet(
            'Exhaustion of reward stock before the request can be processed.',
            textTheme,
          ),
          _Bullet(
            'Logistics and courier service unavailability in the designated delivery area.',
            textTheme,
          ),
          _Bullet(
            'Environmental, political, or regulatory circumstances affecting operations.',
            textTheme,
          ),
          _Bullet(
            'Force majeure events including but not limited to natural disasters, pandemics, and civil unrest.',
            textTheme,
          ),
          _Divider(colorScheme),

          // ── Section 7 ───────────────────────────────────────────────────
          _SectionTitle('7. No Guarantee Clause', textTheme, colorScheme),
          _Body(
            'This section constitutes a critical part of your agreement with FruiteForest. By using the application and participating in the reward program, users unconditionally agree to the following:',
            textTheme,
          ),
          _Bullet(
            'The act of redeeming FruitePoints does not create any enforceable right or guarantee of reward delivery.',
            textTheme,
          ),
          _Bullet(
            'FruiteForest is a best-effort platform and does not operate as a retail or e-commerce service.',
            textTheme,
          ),
          _Bullet(
            'Tree planting commitments are facilitated through third-party environmental organizations; FruiteForest cannot guarantee specific planting timelines, locations, or outcomes.',
            textTheme,
          ),
          _Bullet(
            'The Company does not warrant that rewards described in the catalog will be available at the time of redemption.',
            textTheme,
          ),
          _Bullet(
            'Unfulfilled reward requests are not considered service failures, breaches of contract, or grounds for refunds.',
            textTheme,
          ),
          _Body(
            'Users who proceed with redemption do so with full knowledge and acceptance that the probability of reward fulfillment, while targeted to be high, is not guaranteed, and such probability may vary based on inventory, location, and demand.',
            textTheme,
          ),
          _Divider(colorScheme),

          // ── Section 8 ───────────────────────────────────────────────────
          _SectionTitle(
            '8. No Complaint & Liability Waiver',
            textTheme,
            colorScheme,
          ),
          _Body(
            'As a condition of using FruiteForest and participating in its reward program, users knowingly and voluntarily waive certain rights. This waiver is a non-negotiable term of your agreement with the Company.',
            textTheme,
          ),
          _SubTitle('8.1 Waiver of Complaints', textTheme),
          _Body(
            'By accepting these Terms, users irrevocably agree not to initiate, file, or support any complaint, dispute, legal claim, arbitration, or regulatory inquiry related to:',
            textTheme,
          ),
          _Bullet(
            'Non-delivery of any reward, whether physical or virtual.',
            textTheme,
          ),
          _Bullet(
            'Delayed processing or fulfillment of redemption requests.',
            textTheme,
          ),
          _Bullet(
            'Partial delivery or substitution of rewards with alternatives.',
            textTheme,
          ),
          _Bullet(
            'Changes to the reward catalog or point system after the user\'s account was created.',
            textTheme,
          ),
          _Bullet(
            'Expiry or forfeiture of FruitePoints under circumstances described in these Terms.',
            textTheme,
          ),
          _SubTitle('8.2 Operator Liability Exclusion', textTheme),
          _Body(
            'FruiteForest and its affiliated entities, owners, directors, employees, and agents shall not be held liable for:',
            textTheme,
          ),
          _Bullet(
            'Any unfulfilled or partially fulfilled reward redemption requests.',
            textTheme,
          ),
          _Bullet(
            'Losses resulting from external supply chain failures, courier errors, or partner non-performance.',
            textTheme,
          ),
          _Bullet(
            'Technical errors resulting in incorrect point allocations, provided good-faith correction is attempted.',
            textTheme,
          ),
          _Bullet(
            'Loss of data or account access due to system maintenance or technical failures.',
            textTheme,
          ),
          _Divider(colorScheme),

          // ── Section 9 ───────────────────────────────────────────────────
          _SectionTitle('9. Fair Usage Policy', textTheme, colorScheme),
          _Body(
            'The FruiteForest platform is built on trust, transparency, and ethical use. To protect all users and the integrity of the platform, the following fair usage standards apply to all registered users.',
            textTheme,
          ),
          _SubTitle('9.1 Prohibited Activities', textTheme),
          _Body('Users must not, under any circumstances:', textTheme),
          _Bullet(
            'Use bots, scripts, macros, or any automated tools to earn FruitePoints.',
            textTheme,
          ),
          _Bullet(
            'Exploit software vulnerabilities, bugs, or glitches in ways that provide unfair advantages.',
            textTheme,
          ),
          _Bullet(
            'Create multiple accounts to circumvent redemption limits or accumulate additional points.',
            textTheme,
          ),
          _Bullet(
            'Resell, transfer, or commercially exchange FruitePoints or associated rewards.',
            textTheme,
          ),
          _Bullet(
            'Engage in collusion with other users to collectively manipulate the point system.',
            textTheme,
          ),
          _Bullet(
            'Misrepresent task completion or fabricate activity data to earn undeserved points.',
            textTheme,
          ),
          _SubTitle('9.2 Monitoring & Enforcement', textTheme),
          _Body(
            'FruiteForest employs automated and manual monitoring mechanisms to detect suspicious activity patterns. The Company reserves the right to investigate any account suspected of violating the Fair Usage Policy without prior notice.',
            textTheme,
          ),
          _SubTitle('9.3 Consequences of Violation', textTheme),
          _Body(
            'Confirmed violations of the Fair Usage Policy may result in:',
            textTheme,
          ),
          _Bullet(
            'Immediate forfeiture of some or all accumulated FruitePoints.',
            textTheme,
          ),
          _Bullet(
            'Temporary suspension of the user\'s account and redemption privileges.',
            textTheme,
          ),
          _Bullet(
            'Permanent ban from the FruiteForest platform without the ability to appeal.',
            textTheme,
          ),
          _Bullet(
            'Legal action in jurisdictions where applicable laws support remedies for fraud or misuse.',
            textTheme,
          ),
          _Divider(colorScheme),

          // ── Section 10 ──────────────────────────────────────────────────
          _SectionTitle(
            '10. Modifications to Services',
            textTheme,
            colorScheme,
          ),
          _Body(
            'FruiteForest is a dynamic platform that continuously evolves to better serve its user community and adapt to operational and market realities. As such, aspects of the Service may change from time to time.',
            textTheme,
          ),
          _Body(
            'The Company reserves the right, at its sole discretion and at any time, to:',
            textTheme,
          ),
          _Bullet(
            'Introduce new features, tools, or reward categories to the platform.',
            textTheme,
          ),
          _Bullet(
            'Modify, reduce, or remove existing rewards without substitution or compensation.',
            textTheme,
          ),
          _Bullet(
            'Adjust the points required for reward redemption.',
            textTheme,
          ),
          _Bullet(
            'Temporarily or permanently suspend specific features, programs, or the entire platform.',
            textTheme,
          ),
          _Bullet(
            'Engage new third-party partners or terminate existing partnerships affecting service delivery.',
            textTheme,
          ),
          _Body(
            'Where feasible, the Company will provide advance notice of material changes through in-app notifications or email. However, such notice is a courtesy and not an obligation under these Terms.',
            textTheme,
          ),
          _Divider(colorScheme),

          // ── Section 11 ──────────────────────────────────────────────────
          _SectionTitle('11. Termination of Access', textTheme, colorScheme),
          _Body(
            'FruiteForest reserves the right to terminate or suspend your access to the application and all associated services at any time, with or without cause, and with or without prior notice. Scenarios that may lead to termination include but are not limited to:',
            textTheme,
          ),
          _Bullet(
            'Violation of any provision within these Terms & Conditions.',
            textTheme,
          ),
          _Bullet(
            'Engagement in fraudulent, abusive, or harmful activity on the platform.',
            textTheme,
          ),
          _Bullet(
            'Conduct that causes or is reasonably likely to cause harm to other users, third parties, or the Company.',
            textTheme,
          ),
          _Bullet(
            'Receipt of a court order or government directive requiring account closure.',
            textTheme,
          ),
          _Bullet(
            'Long-term account inactivity (as defined by the Company\'s current inactivity policy).',
            textTheme,
          ),
          _Body(
            'Upon termination, all FruitePoints associated with the account will be voided and non-recoverable. The Company has no obligation to provide a copy of account data or points history following termination.',
            textTheme,
          ),
          _Body(
            'Users who believe their account was terminated in error may contact us at [Insert Support Email] with relevant account details. The Company will review termination appeals on a case-by-case basis but is under no obligation to reinstate access.',
            textTheme,
          ),
          _Divider(colorScheme),

          // ── Section 12 ──────────────────────────────────────────────────
          _SectionTitle('12. Privacy Policy', textTheme, colorScheme),
          _Body(
            'FruiteForest is committed to protecting the privacy and security of its users\' personal information. The collection, use, and storage of your personal data is governed by our Privacy Policy, which forms part of these Terms by reference.',
            textTheme,
          ),
          _SubTitle('12.1 Data Collection', textTheme),
          _Body(
            'We may collect the following categories of personal data:',
            textTheme,
          ),
          _Bullet(
            'Identity data: name, date of birth, email address, and phone number.',
            textTheme,
          ),
          _Bullet(
            'Account data: username, preferences, activity history, and point balance.',
            textTheme,
          ),
          _Bullet(
            'Technical data: device type, operating system, IP address, and app usage analytics.',
            textTheme,
          ),
          _Bullet(
            'Delivery data: postal address, delivery instructions, and contact preferences (collected only when a reward redemption is initiated).',
            textTheme,
          ),
          _SubTitle('12.2 Data Usage', textTheme),
          _Body('Your data is used strictly for:', textTheme),
          _Bullet(
            'Providing and improving the FruiteForest application experience.',
            textTheme,
          ),
          _Bullet(
            'Processing reward redemption requests and coordinating delivery logistics.',
            textTheme,
          ),
          _Bullet(
            'Sending relevant in-app notifications, updates, and reward status communications.',
            textTheme,
          ),
          _Bullet(
            'Detecting and preventing fraudulent, abusive, or unauthorized activity.',
            textTheme,
          ),
          _SubTitle('12.3 Data Sharing', textTheme),
          _Body(
            'We do not sell, rent, or broker your personal data to advertisers or data brokers. We may share data with trusted third-party service providers solely for operational purposes (e.g., delivery couriers, environmental partner NGOs), subject to strict confidentiality agreements.',
            textTheme,
          ),
          _SubTitle('12.4 Data Retention', textTheme),
          _Body(
            'We retain your personal data for as long as your account is active or as required by applicable law. Upon account closure, personal data will be deleted or anonymized within a reasonable period, subject to any legal retention obligations.',
            textTheme,
          ),
          _Divider(colorScheme),

          // ── Section 13 ──────────────────────────────────────────────────
          _SectionTitle('13. Intellectual Property', textTheme, colorScheme),
          _Body(
            'All intellectual property associated with FruiteForest — including but not limited to the application code, user interface design, visual assets, logos, icons, trademarks, service marks, reward concepts, and written content — is the exclusive property of FruiteForest or its licensors.',
            textTheme,
          ),
          _Bullet(
            'Users are granted a limited, non-exclusive, non-transferable, revocable license to use the application solely for its intended personal productivity and reward purposes.',
            textTheme,
          ),
          _Bullet(
            'Users may not copy, replicate, modify, adapt, translate, decompile, reverse-engineer, disassemble, or create derivative works based on the application or its content.',
            textTheme,
          ),
          _Bullet(
            'Unauthorized commercial use of any FruiteForest intellectual property is strictly prohibited.',
            textTheme,
          ),
          _Bullet(
            'All trademarks, trade names, and logos displayed within the app are registered or common-law trademarks of FruiteForest or respective third parties.',
            textTheme,
          ),
          _Body(
            'Violations of intellectual property rights may result in account suspension and may subject the violating party to civil and criminal liability under applicable intellectual property laws.',
            textTheme,
          ),
          _Divider(colorScheme),

          // ── Section 14 ──────────────────────────────────────────────────
          _SectionTitle('14. Limitation of Liability', textTheme, colorScheme),
          _Body(
            'To the maximum extent permitted by applicable law, FruiteForest, its parent company, affiliates, licensors, service providers, employees, agents, officers, and directors shall not be liable for any of the following:',
            textTheme,
          ),
          _Bullet(
            'Indirect, incidental, special, consequential, or punitive damages arising from your use of the application.',
            textTheme,
          ),
          _Bullet(
            'Loss of anticipated rewards, profits, revenue, data, goodwill, or any other intangible losses.',
            textTheme,
          ),
          _Bullet(
            'Service interruptions, system downtime, data breaches (where reasonable security measures were in place), or technical failures.',
            textTheme,
          ),
          _Bullet(
            'Third-party actions or failures that affect reward delivery or service availability.',
            textTheme,
          ),
          _Bullet(
            'Any reliance placed by the user on the accuracy or completeness of information provided within the app.',
            textTheme,
          ),
          _Body(
            'The cumulative liability of FruiteForest for any claim arising from or related to these Terms or the use of the application shall not exceed the total amount of fees or consideration, if any, paid by the user to FruiteForest in the twelve (12) months preceding the event giving rise to the claim.',
            textTheme,
          ),
          _Body(
            'The application is provided on an "as-is" and "as-available" basis. FruiteForest makes no representations or warranties of any kind, express or implied, regarding the accuracy, reliability, availability, or fitness for a particular purpose of the service.',
            textTheme,
          ),
          _Divider(colorScheme),

          // ── Section 15 ──────────────────────────────────────────────────
          _SectionTitle('15. Indemnification', textTheme, colorScheme),
          _Body(
            'You agree to defend, indemnify, and hold harmless FruiteForest, its affiliated companies, subsidiaries, licensors, service providers, officers, directors, agents, contractors, and employees from and against any and all claims, damages, obligations, losses, liabilities, costs, and expenses (including reasonable attorney\'s fees) arising from or related to:',
            textTheme,
          ),
          _Bullet(
            'Your use or misuse of the FruiteForest application or services.',
            textTheme,
          ),
          _Bullet(
            'Your violation of any provision of these Terms & Conditions.',
            textTheme,
          ),
          _Bullet(
            'Your violation of any third-party rights, including intellectual property, privacy, or data rights.',
            textTheme,
          ),
          _Bullet(
            'Your submission of false, misleading, or fraudulent information during registration or reward redemption.',
            textTheme,
          ),
          _Bullet(
            'Any harm caused to other users or third parties as a result of your actions or omissions on the platform.',
            textTheme,
          ),
          _Body(
            'FruiteForest reserves the right to assume the exclusive defense and control of any matter subject to indemnification by you, in which event you agree to cooperate fully with the Company\'s defense of such claims.',
            textTheme,
          ),
          _Divider(colorScheme),

          // ── Section 16 ──────────────────────────────────────────────────
          _SectionTitle('16. Changes to Terms', textTheme, colorScheme),
          _Body(
            'FruiteForest reserves the right to update, amend, or replace these Terms & Conditions at any time at its sole discretion. Changes will be effective upon posting the revised Terms within the application and/or sending notification to registered users.',
            textTheme,
          ),
          _Bullet(
            'The "Effective Date" at the top of these Terms indicates when the most recent version was published.',
            textTheme,
          ),
          _Bullet(
            'Material changes will be communicated through in-app alerts or push notifications where technically feasible.',
            textTheme,
          ),
          _Bullet(
            'Your continued use of the application after any revision constitutes your full acceptance of the revised Terms.',
            textTheme,
          ),
          _Bullet(
            'If you do not agree with the revised Terms, you must stop using the application and delete your account.',
            textTheme,
          ),
          _Body(
            'We encourage users to periodically review these Terms to remain informed of any updates. Archived versions of prior Terms may be made available upon written request.',
            textTheme,
          ),
          _Divider(colorScheme),

          // ── Section 17 ──────────────────────────────────────────────────
          _SectionTitle(
            '17. Governing Law & Dispute Resolution',
            textTheme,
            colorScheme,
          ),
          _SubTitle('17.1 Governing Law', textTheme),
          _Body(
            'These Terms & Conditions, and any dispute arising out of or relating to them or the use of the FruiteForest application, shall be governed by and construed in accordance with the laws of [Your Country/State], without regard to its conflict of law provisions.',
            textTheme,
          ),
          _SubTitle('17.2 Informal Resolution', textTheme),
          _Body(
            'Before initiating any formal legal proceedings, users agree to first attempt to resolve any dispute informally by contacting FruiteForest at the email address provided in Section 18. The Company will make reasonable efforts to resolve the issue within 30 days of receiving a written description of the dispute.',
            textTheme,
          ),
          _SubTitle('17.3 Jurisdiction', textTheme),
          _Body(
            'If informal resolution is unsuccessful, any legal action or proceeding shall be brought exclusively in the courts of competent jurisdiction located in [Your City/State]. Users irrevocably consent to the personal jurisdiction and venue of such courts for the purpose of litigating any such claim.',
            textTheme,
          ),
          _SubTitle('17.4 Waiver of Class Action', textTheme),
          _Body(
            'Users agree that any claims must be brought individually and not as a plaintiff or class member in any purported class action, collective action, or representative proceeding. The Company and users waive their rights to a trial by jury.',
            textTheme,
          ),
          _Divider(colorScheme),

          // ── Final Acknowledgment ────────────────────────────────────────
          const SizedBox(height: 24),
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: colorScheme.primaryContainer.withOpacity(0.25),
              borderRadius: BorderRadius.circular(14),
              border: Border.all(
                color: colorScheme.primary.withOpacity(0.5),
                width: 1.5,
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(
                      Icons.verified_outlined,
                      color: colorScheme.primary,
                      size: 20,
                    ),
                    const SizedBox(width: 8),
                    Text(
                      'Final Acknowledgment',
                      style: textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: colorScheme.primary,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Text(
                  'By registering for, accessing, or using the FruiteForest application, you confirm that you have read and understood these Terms & Conditions in their entirety. You explicitly and irrevocably acknowledge the following:',
                  style: textTheme.bodyMedium,
                ),
                const SizedBox(height: 10),
                _Bullet(
                  'Rewards offered by FruiteForest are limited in quantity and availability and are therefore not guaranteed to every user who submits a redemption request.',
                  textTheme,
                ),
                _Bullet(
                  'Reward redemption is opportunity-based and operates on a best-effort, first-come-first-served model. It is not an entitlement or a right.',
                  textTheme,
                ),
                _Bullet(
                  'You voluntarily and knowingly waive any and all rights to dispute, complain, or seek legal remedy for non-delivery, partial delivery, or delayed delivery of any reward.',
                  textTheme,
                ),
                _Bullet(
                  'FruitePoints carry no monetary value and cannot be converted into cash or any financial equivalent under any circumstances.',
                  textTheme,
                ),
                _Bullet(
                  'These Terms may be updated at any time without prior individual notice, and continued use of the app constitutes acceptance of all future revisions.',
                  textTheme,
                ),
                const SizedBox(height: 12),
                Text(
                  'If you have any questions about these Terms before accepting them, please contact us at [Insert Support Email] before proceeding to use the application.',
                  style: textTheme.bodySmall?.copyWith(
                    fontStyle: FontStyle.italic,
                    color: colorScheme.onSurface.withOpacity(0.7),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 40),
        ],
      ),
    );
  }
}

// ── Helper Widgets ────────────────────────────────────────────────────────────

class _SectionTitle extends StatelessWidget {
  final String text;
  final TextTheme textTheme;
  final ColorScheme colorScheme;

  const _SectionTitle(this.text, this.textTheme, this.colorScheme);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 24, bottom: 8),
      child: Text(
        text,
        style: textTheme.titleMedium?.copyWith(
          fontWeight: FontWeight.bold,
          color: colorScheme.primary,
          letterSpacing: 0.2,
        ),
      ),
    );
  }
}

class _SubTitle extends StatelessWidget {
  final String text;
  final TextTheme textTheme;

  const _SubTitle(this.text, this.textTheme);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 12, bottom: 4),
      child: Text(
        text,
        style: textTheme.bodyMedium?.copyWith(
          fontWeight: FontWeight.w700,
          decoration: TextDecoration.underline,
          decorationStyle: TextDecorationStyle.dotted,
        ),
      ),
    );
  }
}

class _Body extends StatelessWidget {
  final String text;
  final TextTheme textTheme;

  const _Body(this.text, this.textTheme);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Text(text, style: textTheme.bodyMedium?.copyWith(height: 1.6)),
    );
  }
}

class _Bullet extends StatelessWidget {
  final String text;
  final TextTheme textTheme;

  const _Bullet(this.text, this.textTheme);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 12, bottom: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 2),
            child: Text(
              '•  ',
              style: textTheme.bodyMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          Expanded(
            child: Text(
              text,
              style: textTheme.bodyMedium?.copyWith(height: 1.5),
            ),
          ),
        ],
      ),
    );
  }
}

class _MetaText extends StatelessWidget {
  final String text;
  final TextTheme textTheme;

  const _MetaText(this.text, this.textTheme);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 2),
      child: Text(
        text,
        style: textTheme.bodySmall?.copyWith(fontStyle: FontStyle.italic),
      ),
    );
  }
}

class _Divider extends StatelessWidget {
  final ColorScheme colorScheme;
  const _Divider(this.colorScheme);

  @override
  Widget build(BuildContext context) {
    return Divider(
      color: colorScheme.outline.withOpacity(0.3),
      height: 1,
      thickness: 1,
    );
  }
}
