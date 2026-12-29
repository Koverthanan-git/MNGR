import 'models.dart';

class FinanceSeeds {
  const FinanceSeeds._();

  static List<CategoryRecord> defaultCategories(String hlc) => [
        // Required Indian default expense categories
        CategoryRecord(id: 'cat_grocery', name: 'Grocery', kind: CategoryKind.expense, sortOrder: 1, updatedAtHlc: hlc),
        CategoryRecord(id: 'cat_vegetables', name: 'Vegetables', kind: CategoryKind.expense, sortOrder: 2, updatedAtHlc: hlc),
        CategoryRecord(id: 'cat_milk', name: 'Milk', kind: CategoryKind.expense, sortOrder: 3, updatedAtHlc: hlc),
        CategoryRecord(id: 'cat_food', name: 'Food', kind: CategoryKind.expense, sortOrder: 4, updatedAtHlc: hlc),
        CategoryRecord(id: 'cat_tea_coffee', name: 'Tea/Coffee', kind: CategoryKind.expense, sortOrder: 5, updatedAtHlc: hlc),
        CategoryRecord(id: 'cat_snacks', name: 'Snacks', kind: CategoryKind.expense, sortOrder: 6, updatedAtHlc: hlc),
        CategoryRecord(id: 'cat_gas', name: 'Gas', kind: CategoryKind.expense, sortOrder: 7, updatedAtHlc: hlc),
        CategoryRecord(id: 'cat_electricity', name: 'Electricity', kind: CategoryKind.expense, sortOrder: 8, updatedAtHlc: hlc),
        CategoryRecord(id: 'cat_mobile_internet', name: 'Mobile/Internet', kind: CategoryKind.expense, sortOrder: 9, updatedAtHlc: hlc),
        CategoryRecord(id: 'cat_petrol', name: 'Petrol', kind: CategoryKind.expense, sortOrder: 10, updatedAtHlc: hlc),
        CategoryRecord(id: 'cat_bus_auto', name: 'Bus/Auto', kind: CategoryKind.expense, sortOrder: 11, updatedAtHlc: hlc),
        CategoryRecord(id: 'cat_medical', name: 'Medical', kind: CategoryKind.expense, sortOrder: 12, updatedAtHlc: hlc),
        CategoryRecord(id: 'cat_school', name: 'School', kind: CategoryKind.expense, sortOrder: 13, updatedAtHlc: hlc),
        CategoryRecord(id: 'cat_emi', name: 'EMI', kind: CategoryKind.expense, sortOrder: 14, updatedAtHlc: hlc),
        CategoryRecord(id: 'cat_temple_donation', name: 'Temple/Donation', kind: CategoryKind.expense, sortOrder: 15, updatedAtHlc: hlc),
        CategoryRecord(id: 'cat_functions', name: 'Functions', kind: CategoryKind.expense, sortOrder: 16, updatedAtHlc: hlc),
        CategoryRecord(id: 'cat_other_expense', name: 'Other Expense', kind: CategoryKind.expense, sortOrder: 17, updatedAtHlc: hlc),
        CategoryRecord(
          id: 'cat_reconcile_expense',
          name: 'Reconciliation Adjustment',
          kind: CategoryKind.expense,
          isSystem: true,
          sortOrder: 998,
          updatedAtHlc: hlc,
        ),

        // Income categories
        CategoryRecord(id: 'cat_salary', name: 'Salary', kind: CategoryKind.income, sortOrder: 101, updatedAtHlc: hlc),
        CategoryRecord(id: 'cat_rental_income', name: 'Rental Income', kind: CategoryKind.income, sortOrder: 102, updatedAtHlc: hlc),
        CategoryRecord(id: 'cat_deposit_recovery', name: 'Deposit Recovery', kind: CategoryKind.income, sortOrder: 103, updatedAtHlc: hlc),
        CategoryRecord(id: 'cat_interest', name: 'Interest', kind: CategoryKind.income, sortOrder: 104, updatedAtHlc: hlc),
        CategoryRecord(id: 'cat_other_income', name: 'Other Income', kind: CategoryKind.income, sortOrder: 105, updatedAtHlc: hlc),
        CategoryRecord(
          id: 'cat_reconcile_income',
          name: 'Reconciliation Adjustment',
          kind: CategoryKind.income,
          isSystem: true,
          sortOrder: 999,
          updatedAtHlc: hlc,
        ),
      ];

  static List<QuickPresetRecord> defaultPresets(String hlc) => [
        QuickPresetRecord(
          id: 'preset_tea',
          label: 'Tea',
          paymentMethod: PaymentMethod.cash,
          lines: const [PresetSplitLine(categoryId: 'cat_tea_coffee', amountPaise: 1500, note: 'Tea')],
          sortOrder: 1,
          updatedAtHlc: hlc,
        ),
        QuickPresetRecord(
          id: 'preset_coffee',
          label: 'Coffee',
          paymentMethod: PaymentMethod.cash,
          lines: const [PresetSplitLine(categoryId: 'cat_tea_coffee', amountPaise: 2000, note: 'Coffee')],
          sortOrder: 2,
          updatedAtHlc: hlc,
        ),
        QuickPresetRecord(
          id: 'preset_snack',
          label: 'Snack',
          paymentMethod: PaymentMethod.cash,
          lines: const [PresetSplitLine(categoryId: 'cat_snacks', amountPaise: 2000, note: 'Snack')],
          sortOrder: 3,
          updatedAtHlc: hlc,
        ),
        QuickPresetRecord(
          id: 'preset_tea_snack',
          label: 'Tea + Snack',
          paymentMethod: PaymentMethod.cash,
          lines: const [
            PresetSplitLine(categoryId: 'cat_tea_coffee', amountPaise: 1500, note: 'Tea'),
            PresetSplitLine(categoryId: 'cat_snacks', amountPaise: 2000, note: 'Snack'),
          ],
          sortOrder: 4,
          updatedAtHlc: hlc,
        ),
      ];
}
