import 'package:library_app/book.dart';
import 'package:library_app/library_main_file.dart';

class Library {
  List<Book> bookList = [];
  List<Loan> loanList = [];
  void addBook(Book book){
    bookList.add(book);

  }
  void displayBooks(){
    for(var book in bookList){
      print({book.title,book.author,book.isbn,book.isAvailable});
    }
  }
  void listBook(Book book, Member  member){
if(book.isAvailable == true){
book.isAvailable = false;
loanList.add(Loan(member, book, DateTime.now()));
}else{
  print("${book.title} is not available");
}
  }
  void loanBook(){
    for(var loan in loanList){
      print("${loan.books.title}, ${loan.books.author},${loan.books.isbn},${loan.books.isAvailable} ");

    }
  }
}

