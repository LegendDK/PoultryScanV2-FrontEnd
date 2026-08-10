import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import '../../../../models/history_model.dart';
import '../../../../providers/history_provider.dart';
import '../../../../providers/language_provider.dart';
import '../../../../shared/app_bottom_sheet.dart';
import '../../../../services/pdf_service.dart';
import '../../../../services/share_service.dart';

class DetailActionButtons extends StatefulWidget {
  final HistoryModel history;

  const DetailActionButtons({
    super.key,
    required this.history,
  });

  @override
  State<DetailActionButtons> createState() => _DetailActionButtonsState();
}

class _DetailActionButtonsState extends State<DetailActionButtons> {
  bool _isExporting = false;
  bool _isSharing = false;
  bool _isDeleting = false;

  Future<void> _handleDelete(BuildContext context) async {
    final lp = context.read<LanguageProvider>();
    final scaffoldMessenger = ScaffoldMessenger.of(context);
    final historyProvider = context.read<HistoryProvider>();

    await showAppBottomSheet(
      context,
      title: lp.translate("Hapus Riwayat", "Delete History"),
      description: lp.translate(
        "Apakah Anda yakin ingin menghapus hasil scan ini? Tindakan ini tidak dapat dibatalkan.",
        "Are you sure you want to delete this scan result? This action cannot be undone."
      ),
      icon: Icons.delete_outline_rounded,
      iconColor: Colors.red,
      confirmText: lp.translate("Hapus", "Delete"),
      cancelText: lp.translate("Batal", "Cancel"),
      confirmColor: Colors.red,
      onConfirm: () async {
        setState(() => _isDeleting = true);
        try {
          await historyProvider.deleteHistory(widget.history.id);
          if (context.mounted) {
            Navigator.pop(context); 
            scaffoldMessenger.showSnackBar(
              SnackBar(
                content: Text(lp.translate("Riwayat berhasil dihapus", "History deleted successfully")), 
                backgroundColor: const Color(0xff2E7D5A)
              ),
            );
          }
        } catch (e) {
          scaffoldMessenger.showSnackBar(
            SnackBar(
              content: Text("${lp.translate('Gagal menghapus riwayat', 'Failed to delete history')}: ${e.toString()}"), 
              backgroundColor: Colors.red
            ),
          );
        } finally {
          if (mounted) setState(() => _isDeleting = false);
        }
      },
    );
  }

  Future<void> _handleExport() async {
    final lp = context.read<LanguageProvider>();
    setState(() => _isExporting = true);
    try {
      await PdfService.exportHistoryPdf(context, widget.history);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(lp.translate("Laporan PDF berhasil dibuat", "PDF report created successfully")), 
            backgroundColor: const Color(0xff2E7D5A)
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text("${lp.translate('Gagal ekspor PDF', 'Failed to export PDF')}: ${e.toString()}"), 
            backgroundColor: Colors.red
          ),
        );
      }
    } finally {
      if (mounted) setState(() => _isExporting = false);
    }
  }

  Future<void> _handleShare() async {
    final lp = context.read<LanguageProvider>();
    setState(() => _isSharing = true);
    try {
      await ShareService.shareHistory(context, widget.history);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(lp.translate("Hasil berhasil dibagikan", "Result shared successfully")), 
            backgroundColor: const Color(0xff2E7D5A)
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text("${lp.translate('Gagal berbagi', 'Failed to share')}: ${e.toString()}"), 
            backgroundColor: Colors.red
          ),
        );
      }
    } finally {
      if (mounted) setState(() => _isSharing = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final lp = context.watch<LanguageProvider>();

    return Column(
      children: [
        /// SHARE
        SizedBox(
          width: double.infinity,
          height: 56,
          child: FilledButton.icon(
            style: FilledButton.styleFrom(
              backgroundColor: const Color(0xff2E7D5A),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(18),
              ),
            ),
            onPressed: _isSharing || _isExporting || _isDeleting ? null : _handleShare,
            icon: _isSharing 
              ? const SizedBox(width: 20, height: 20, child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2))
              : const Icon(Icons.share_rounded),
            label: FittedBox(
              fit: BoxFit.scaleDown,
              child: Text(
                _isSharing ? lp.translate("Berbagi...", "Sharing...") : lp.translate("Bagikan Hasil", "Share Result"),
                style: GoogleFonts.poppins(
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
        ),

        const SizedBox(height: 14),

        Row(
          children: [
            /// EXPORT
            Expanded(
              child: SizedBox(
                height: 54,
                child: OutlinedButton.icon(
                  style: OutlinedButton.styleFrom(
                    side: const BorderSide(
                      color: Color(0xff2E7D5A),
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(18),
                    ),
                  ),
                  onPressed: _isSharing || _isExporting || _isDeleting ? null : _handleExport,
                  icon: _isExporting
                    ? const SizedBox(width: 18, height: 18, child: CircularProgressIndicator(color: Color(0xff2E7D5A), strokeWidth: 2))
                    : const Icon(Icons.picture_as_pdf_outlined),
                  label: FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Text(
                      _isExporting ? lp.translate("Memproses...", "Processing...") : lp.translate("Ekspor", "Export"),
                      style: GoogleFonts.poppins(
                        fontWeight: FontWeight.w500,
                        color: const Color(0xff2E7D5A),
                      ),
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(width: 12),

            /// DELETE
            Expanded(
              child: SizedBox(
                height: 54,
                child: OutlinedButton.icon(
                  style: OutlinedButton.styleFrom(
                    foregroundColor: Colors.red,
                    side: const BorderSide(
                      color: Colors.red,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(18),
                    ),
                  ),
                  onPressed: _isSharing || _isExporting || _isDeleting ? null : () => _handleDelete(context),
                  icon: _isDeleting
                    ? const SizedBox(width: 18, height: 18, child: CircularProgressIndicator(color: Colors.red, strokeWidth: 2))
                    : const Icon(Icons.delete_outline_rounded),
                  label: FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Text(
                      _isDeleting ? lp.translate("Menghapus...", "Deleting...") : lp.translate("Hapus", "Delete"),
                      style: GoogleFonts.poppins(
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
