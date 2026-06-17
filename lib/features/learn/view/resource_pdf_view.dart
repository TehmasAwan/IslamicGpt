import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:path_provider/path_provider.dart';
import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';
import 'package:islamicgpt/app/theme/app_colors.dart';

class ResourcePdfView extends StatefulWidget {
  final String title;
  final String pdfAssetPath; // 👈 asset path instead of URL
  final LinearGradient appBarGradient;

  const ResourcePdfView({
    super.key,
    required this.title,
    required this.pdfAssetPath,
    required this.appBarGradient,
  });

  @override
  State<ResourcePdfView> createState() => _ResourcePdfViewState();
}

class _ResourcePdfViewState extends State<ResourcePdfView> {
  String? _localFilePath;
  bool _isLoading = true;
  bool _hasError = false;

  @override
  void initState() {
    super.initState();
    _loadPdfFromAssets();
  }

  Future<void> _loadPdfFromAssets() async {
    try {
      // Copy asset PDF to temp directory (required by SfPdfViewer)
      final byteData = await rootBundle.load(widget.pdfAssetPath);
      final tempDir = await getTemporaryDirectory();

      // Use the filename from the asset path
      final fileName = widget.pdfAssetPath.split('/').last;
      final file = File('${tempDir.path}/$fileName');
      await file.writeAsBytes(byteData.buffer.asUint8List());

      if (!mounted) return;
      setState(() {
        _localFilePath = file.path;
        _isLoading = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _isLoading = false;
        _hasError = true;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: isDark ? AppColors.darkBackground : AppColors.background,
      appBar: AppBar(
        title: Text(
          widget.title,
          style: TextStyle(
            fontSize: 16.sp,
            fontWeight: FontWeight.w800,
            color: Colors.white,
          ),
        ),
        centerTitle: true,
        flexibleSpace: Container(
          decoration: BoxDecoration(gradient: widget.appBarGradient),
        ),
      ),
      body: Stack(
        children: [
          // ✅ PDF loaded from local file
          if (_localFilePath != null && !_hasError)
            SfPdfViewer.file(
              File(_localFilePath!),
              onDocumentLoaded: (_) {
                // Already loaded
              },
              onDocumentLoadFailed: (_) {
                setState(() => _hasError = true);
              },
            ),

          // Loading indicator
          if (_isLoading)
            Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const CircularProgressIndicator(
                    valueColor: AlwaysStoppedAnimation<Color>(AppColors.purple),
                  ),
                  SizedBox(height: 20.h),
                  Text(
                    'Opening ${widget.title}...',
                    style: TextStyle(
                      color: isDark ? Colors.white70 : AppColors.textMuted,
                      fontSize: 14.sp,
                    ),
                  ),
                ],
              ),
            ),

          // Error state
          if (_hasError)
            Center(
              child: Padding(
                padding: EdgeInsets.all(32.w),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.error_outline_rounded,
                      color: Colors.redAccent,
                      size: 64.sp,
                    ),
                    SizedBox(height: 20.h),
                    Text(
                      'Failed to load PDF',
                      style: TextStyle(
                        fontSize: 20.sp,
                        fontWeight: FontWeight.bold,
                        color: isDark ? Colors.white : AppColors.textPrimary,
                      ),
                    ),
                    SizedBox(height: 12.h),
                    Text(
                      'Could not open the file. Please make sure the PDF is correctly added to assets.',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 14.sp,
                        color: AppColors.textMuted,
                        height: 1.5,
                      ),
                    ),
                    SizedBox(height: 32.h),
                    ElevatedButton.icon(
                      onPressed: () {
                        setState(() {
                          _isLoading = true;
                          _hasError = false;
                          _localFilePath = null;
                        });
                        _loadPdfFromAssets();
                      },
                      icon: const Icon(Icons.refresh_rounded),
                      label: const Text('Retry'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.purple,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12.r),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }
}
