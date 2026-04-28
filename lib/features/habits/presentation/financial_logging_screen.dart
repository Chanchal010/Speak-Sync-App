import 'package:flutter/material.dart';
import 'package:speak_sync_app/core/di/injection.dart';
import 'package:speak_sync_app/features/habits/data/models/financial_log_model.dart';
import 'package:speak_sync_app/features/habits/data/models/habit_model.dart';
import 'package:speak_sync_app/features/habits/data/repositories/financial_log_repository.dart';
import 'package:speak_sync_app/shared/theme/app_theme.dart';

class FinancialLoggingScreen extends StatefulWidget {
  final HabitModel habit;

  const FinancialLoggingScreen({
    super.key,
    required this.habit,
  });

  @override
  State<FinancialLoggingScreen> createState() => _FinancialLoggingScreenState();
}

class _FinancialLoggingScreenState extends State<FinancialLoggingScreen> {
  final _financialLogRepository = getIt<FinancialLogRepository>();
  final _formKey = GlobalKey<FormState>();

  String _transactionType = 'expense';
  double _amount = 0.0;
  String _category = 'Groceries';
  String _description = '';
  int? _necessityScore; // CRITICAL: 1-5 (need vs want)
  String? _associatedMood;
  bool _plannedPurchase = false;

  bool _isLoading = false;

  final _expenseCategories = const [
    'Groceries', 'Dining Out', 'Transport', 'Entertainment',
    'Shopping', 'Bills', 'Healthcare', 'Education', 'Other'
  ];

  final _moods = const ['Happy', 'Stressed', 'Neutral', 'Excited', 'Anxious'];

  Future<void> _submitLog() async {
    if (!_formKey.currentState!.validate()) return;

    _formKey.currentState!.save();

    setState(() => _isLoading = true);

    try {
      final dto = CreateFinancialLogDto(
        transactionType: _transactionType,
        amount: _amount,
        category: _category,
        description: _description,
        necessityScore: _necessityScore,
        associatedMood: _associatedMood,
        plannedPurchase: _plannedPurchase,
      );

      await _financialLogRepository.createFinancialLog(widget.habit.id, dto);

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Financial log saved successfully!'),
            backgroundColor: Colors.green,
          ),
        );
        Navigator.pop(context, true);
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Failed to save: $e'),
            backgroundColor: Colors.red,
          ),
        );
      }
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundDark,
      appBar: AppBar(
        title: const Text('Log Transaction'),
        backgroundColor: AppColors.surfaceDark,
        foregroundColor: AppColors.textWhite,
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            // Transaction Type
            const Text(
              'Transaction Type',
              style: TextStyle(
                color: AppColors.textWhite,
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: _buildTypeButton('expense', '💸 Expense', Colors.red),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _buildTypeButton('income', '💰 Income', Colors.green),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _buildTypeButton('savings', '🏦 Savings', Colors.blue),
                ),
              ],
            ),

            const SizedBox(height: 24),

            // Amount
            const Text(
              'Amount',
              style: TextStyle(
                color: AppColors.textWhite,
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),
            TextFormField(
              style: const TextStyle(color: AppColors.textWhite, fontSize: 24),
              decoration: InputDecoration(
                prefixText: '\$ ',
                prefixStyle: const TextStyle(
                  color: AppColors.primaryPurple,
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
                filled: true,
                fillColor: AppColors.surfaceDark.withOpacity(0.5),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
              ),
              keyboardType: TextInputType.numberWithOptions(decimal: true),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Please enter an amount';
                }
                if (double.tryParse(value) == null) {
                  return 'Please enter a valid number';
                }
                return null;
              },
              onSaved: (value) => _amount = double.tryParse(value ?? '0') ?? 0.0,
            ),

            const SizedBox(height: 24),

            // Category
            const Text(
              'Category',
              style: TextStyle(
                color: AppColors.textWhite,
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: _expenseCategories.map((cat) {
                final isSelected = _category == cat;
                return GestureDetector(
                  onTap: () => setState(() => _category = cat),
                  child: Chip(
                    label: Text(cat),
                    backgroundColor: isSelected
                        ? AppColors.primaryPurple
                        : AppColors.surfaceDark.withOpacity(0.5),
                    labelStyle: TextStyle(
                      color: isSelected ? Colors.white : AppColors.textGray,
                      fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                    ),
                    side: BorderSide(
                      color: isSelected
                          ? AppColors.primaryPurple
                          : AppColors.textGray.withOpacity(0.3),
                    ),
                  ),
                );
              }).toList(),
            ),

            const SizedBox(height: 24),

            // Description
            const Text(
              'Description',
              style: TextStyle(
                color: AppColors.textWhite,
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            TextFormField(
              style: const TextStyle(color: AppColors.textWhite),
              decoration: InputDecoration(
                hintText: 'What did you buy/earn?',
                hintStyle: TextStyle(color: AppColors.textGray),
                filled: true,
                fillColor: AppColors.surfaceDark.withOpacity(0.5),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
              ),
              maxLines: 2,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Please enter a description';
                }
                return null;
              },
              onSaved: (value) => _description = value ?? '',
            ),

            const SizedBox(height: 24),

            // Necessity Score - CRITICAL FOR AI
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppColors.primaryPurple.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: AppColors.primaryPurple.withOpacity(0.3),
                  width: 2,
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Icon(
                        Icons.priority_high,
                        color: AppColors.primaryPurple,
                        size: 20,
                      ),
                      const SizedBox(width: 8),
                      const Text(
                        'Was This a Need or Want?',
                        style: TextStyle(
                          color: AppColors.textWhite,
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Necessity Score (1=Want, 5=Need)',
                    style: TextStyle(
                      color: AppColors.textGray,
                      fontSize: 12,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: List.generate(5, (index) {
                      final score = index + 1;
                      final isSelected = _necessityScore == score;
                      return Expanded(
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 4),
                          child: GestureDetector(
                            onTap: () => setState(() => _necessityScore = score),
                            child: Container(
                              padding: const EdgeInsets.symmetric(vertical: 12),
                              decoration: BoxDecoration(
                                color: isSelected
                                    ? AppColors.primaryPurple
                                    : AppColors.surfaceDark.withOpacity(0.5),
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(
                                  color: isSelected
                                      ? AppColors.primaryPurple
                                      : AppColors.textGray.withOpacity(0.3),
                                ),
                              ),
                              child: Column(
                                children: [
                                  Text(
                                    _getNecessityEmoji(score),
                                    style: const TextStyle(fontSize: 24),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    score.toString(),
                                    style: TextStyle(
                                      color: isSelected ? Colors.white : AppColors.textGray,
                                      fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      );
                    }),
                  ),
                  const SizedBox(height: 8),
                  const Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Want',
                        style: TextStyle(color: AppColors.textGray, fontSize: 12),
                      ),
                      Text(
                        'Need',
                        style: TextStyle(color: AppColors.textGray, fontSize: 12),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // Mood
            const Text(
              'How Were You Feeling?',
              style: TextStyle(
                color: AppColors.textWhite,
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: _moods.map((mood) {
                final isSelected = _associatedMood == mood;
                return GestureDetector(
                  onTap: () => setState(() => _associatedMood = mood),
                  child: Chip(
                    label: Text(mood),
                    backgroundColor: isSelected
                        ? AppColors.primaryPurple
                        : AppColors.surfaceDark.withOpacity(0.5),
                    labelStyle: TextStyle(
                      color: isSelected ? Colors.white : AppColors.textGray,
                      fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                    ),
                    side: BorderSide(
                      color: isSelected
                          ? AppColors.primaryPurple
                          : AppColors.textGray.withOpacity(0.3),
                    ),
                  ),
                );
              }).toList(),
            ),

            const SizedBox(height: 24),

            // Planned Purchase
            CheckboxListTile(
              title: const Text(
                'This was a planned purchase',
                style: TextStyle(color: AppColors.textWhite),
              ),
              value: _plannedPurchase,
              onChanged: (value) => setState(() => _plannedPurchase = value ?? false),
              activeColor: AppColors.primaryPurple,
              checkColor: Colors.white,
              contentPadding: EdgeInsets.zero,
            ),

            const SizedBox(height: 32),

            // Submit Button
            ElevatedButton(
              onPressed: _isLoading ? null : _submitLog,
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primaryPurple,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: _isLoading
                  ? const SizedBox(
                      height: 20,
                      width: 20,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: Colors.white,
                      ),
                    )
                  : const Text(
                      'Save Transaction',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTypeButton(String type, String label, Color color) {
    final isSelected = _transactionType == type;
    return GestureDetector(
      onTap: () => setState(() => _transactionType = type),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(
          color: isSelected
              ? color.withOpacity(0.2)
              : AppColors.surfaceDark.withOpacity(0.5),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isSelected ? color : AppColors.textGray.withOpacity(0.3),
            width: 2,
          ),
        ),
        child: Text(
          label,
          textAlign: TextAlign.center,
          style: TextStyle(
            color: isSelected ? color : AppColors.textGray,
            fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
          ),
        ),
      ),
    );
  }

  String _getNecessityEmoji(int score) {
    switch (score) {
      case 1: return '🎉'; // Pure want
      case 2: return '😊'; // Mostly want
      case 3: return '🤔'; // Neutral
      case 4: return '📋'; // Mostly need
      case 5: return '🏥'; // Essential need
      default: return '🤔';
    }
  }
}
