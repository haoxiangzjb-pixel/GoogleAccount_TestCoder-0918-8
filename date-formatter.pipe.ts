import { Pipe, PipeTransform } from '@angular/core';

@Pipe({
  name: 'dateFormatter'
})
export class DateFormatterPipe implements PipeTransform {
  transform(value: any, format?: string): string {
    if (!value) {
      return '';
    }

    const date = new Date(value);
    
    // 检查日期是否有效
    if (isNaN(date.getTime())) {
      return 'Invalid Date';
    }

    // 默认格式
    if (!format) {
      format = 'yyyy-MM-dd';
    }

    // 定义格式化选项
    const options: Intl.DateTimeFormatOptions = {};

    switch (format) {
      case 'short':
        return date.toLocaleDateString();
      case 'long':
        return date.toLocaleDateString('en-US', { 
          year: 'numeric', 
          month: 'long', 
          day: 'numeric' 
        });
      case 'time':
        return date.toLocaleTimeString();
      case 'datetime':
        return date.toLocaleString();
      case 'yyyy-MM-dd':
        options.year = 'numeric';
        options.month = '2-digit';
        options.day = '2-digit';
        return date.toLocaleDateString('en-CA', options);
      case 'MM/dd/yyyy':
        options.month = '2-digit';
        options.day = '2-digit';
        options.year = 'numeric';
        return date.toLocaleDateString('en-US', options);
      case 'dd/MM/yyyy':
        options.day = '2-digit';
        options.month = '2-digit';
        options.year = 'numeric';
        return date.toLocaleDateString('en-GB', options);
      default:
        // 如果提供了自定义格式，尝试使用基本格式化
        return date.toLocaleDateString();
    }
  }
}