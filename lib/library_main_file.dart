import 'package:flutter/material.dart';
import 'package:library_app/book.dart';

class Member{
  String name;
  String member_id;
  Member(this.member_id, this.name);

}

class Loan {
  Book books;
  Member member;
  DateTime loanDate;
  DateTime? returnDate;
  Loan(this.member,this.books,this.loanDate,[this.returnDate]);
  void returnBook(){
    returnDate = DateTime.now();
    books.isAvailable = true;
  }
}