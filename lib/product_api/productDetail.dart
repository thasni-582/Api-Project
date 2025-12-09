import 'package:api_project/product_api/product_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_rating/flutter_rating.dart';

class Productdetail extends StatefulWidget {
  Product product;
  Productdetail({super.key, required this.product});

  @override
  State<Productdetail> createState() => _ProductdetailState();
}

class _ProductdetailState extends State<Productdetail> {
  @override
  Widget build(BuildContext context) {
    final discountPrice =
        widget.product.price! -
        (widget.product.price! *
            (widget.product.discountPercentage ?? 0) /
            100);

    return Scaffold(
      appBar: AppBar(
        title: Text('Product Details'),
        centerTitle: true,
        backgroundColor: Colors.teal,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: double.infinity,
                height: 400,
                decoration: BoxDecoration(
                  color: Colors.grey,
                  borderRadius: BorderRadius.circular(10),
                  image: DecorationImage(
                    image: NetworkImage(widget.product.images[0]),
                  ),
                ),
              ),
              SizedBox(height: 10),
              Text(
                widget.product.title.toString(),
                style: TextStyle(fontSize: 25),
              ),
              SizedBox(height: 10),
              Text(widget.product.brand ?? '', style: TextStyle(fontSize: 20)),
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Text(
                    widget.product.price.toString(),
                    style: TextStyle(
                      fontSize: 18,
                      decoration: TextDecoration.lineThrough,
                      color: Colors.red,
                    ),
                  ),
                  SizedBox(width: 20),
                  Text(discountPrice.toStringAsFixed(2)),
                  SizedBox(width: 20),
                  StarRating(
                    rating: widget.product.rating!.toDouble(),
                    color: Colors.blue,
                  ),
                  SizedBox(width: 30),
                  Text('(${widget.product.reviews.length.toString()} Reviews)'),
                ],
              ),
              SizedBox(height: 10),
              Text(widget.product.tags[0].toString()),

              SizedBox(height: 10),
              Text(widget.product.description.toString()),
              SizedBox(height: 10),
              Text(widget.product.rating.toString()),
              SizedBox(height: 10),
              // Text(
              //   widget.product.tags[0].toString(),
              //   style: TextStyle(fontSize: 16),
              // ),
              // Row(
              //   children: List.generate(widget.product.tags.length, (index) {
              //     return Container(
              //       padding: EdgeInsets.all(5),
              //       margin: EdgeInsets.all(3),
              //       decoration: BoxDecoration(
              //         borderRadius: BorderRadius.circular(50),
              //         border: Border.all(color: Colors.black),
              //       ),
              //       child: Text(widget.product.tags[index].toString()),
              //     );
              //   }),
              // ),
              SizedBox(height: 10),
              Container(
                width: double.infinity,
                height: 300,
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey),
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Text(
                        'Specifications',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 10),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Brand',
                                style: TextStyle(color: Colors.grey),
                              ),

                              Text(
                                widget.product.brand ?? 'Not Brand Name',
                                style: TextStyle(fontWeight: FontWeight.bold),
                              ),
                            ],
                          ),
                          SizedBox(width: 20),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('Sku', style: TextStyle(color: Colors.grey)),

                              Text(
                                widget.product.sku.toString(),
                                style: TextStyle(fontWeight: FontWeight.bold),
                              ),
                            ],
                          ),
                        ],
                      ),
                      SizedBox(height: 10),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Daimention',
                                style: TextStyle(color: Colors.grey),
                              ),
                              Text(
                                widget.product.dimensions!.depth.toString(),
                                style: TextStyle(fontWeight: FontWeight.bold),
                              ),
                            ],
                          ),
                          SizedBox(width: 10),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Weight',
                                style: TextStyle(color: Colors.grey),
                              ),

                              Text(
                                widget.product.weight.toString(),
                                style: TextStyle(fontWeight: FontWeight.bold),
                              ),
                            ],
                          ),
                        ],
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Warranty',
                                style: TextStyle(color: Colors.grey),
                              ),

                              Text(
                                widget.product.warrantyInformation.toString(),
                                style: TextStyle(fontWeight: FontWeight.bold),
                              ),
                            ],
                          ),
                          SizedBox(width: 20),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Shipping Information',
                                style: TextStyle(color: Colors.grey),
                              ),
                              SizedBox(height: 10),
                              Text(
                                widget.product.shippingInformation.toString(),
                                style: TextStyle(fontWeight: FontWeight.bold),
                              ),
                            ],
                          ),
                        ],
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Availability Status',
                                style: TextStyle(color: Colors.grey),
                              ),

                              Text(
                                widget.product.availabilityStatus.toString(),
                                style: TextStyle(fontWeight: FontWeight.bold),
                              ),
                            ],
                          ),
                          SizedBox(width: 20),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Return Policy',
                                style: TextStyle(color: Colors.grey),
                              ),

                              Text(
                                widget.product.returnPolicy.toString(),
                                style: TextStyle(fontWeight: FontWeight.bold),
                              ),
                            ],
                          ),
                        ],
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Minimum Order Quantity',
                                style: TextStyle(color: Colors.grey),
                              ),

                              Text(
                                widget.product.minimumOrderQuantity.toString(),
                                style: TextStyle(fontWeight: FontWeight.bold),
                              ),
                            ],
                          ),
                          SizedBox(width: 20),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Stock',
                                style: TextStyle(color: Colors.grey),
                              ),

                              Text(
                                widget.product.stock.toString(),
                                style: TextStyle(fontWeight: FontWeight.bold),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 10),
              Container(
                width: double.infinity,
                height: 300,
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey),
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(left: 30),
                          child: Text(
                            'Reviews',
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        SizedBox(width: 170),
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Container(
                            width: 160,
                            height: 40,
                            decoration: BoxDecoration(
                              border: Border.all(color: Colors.blue),
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Text(
                                'See All Reviews',
                                style: TextStyle(
                                  fontSize: 18,
                                  color: Colors.blue,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 10),
                    Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Text(
                                widget.product.reviews[0].reviewerName
                                    .toString(),
                              ),
                            ),
                            SizedBox(width: 200),
                            StarRating(
                              rating: widget.product.reviews[0].rating!
                                  .toDouble(),
                            ),
                          ],
                        ),
                        SizedBox(height: 10),
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Text(
                            widget.product.reviews[0].date.toString(),
                          ),
                        ),
                        SizedBox(height: 10),
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Text(
                            widget.product.reviews[0].comment.toString(),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              ListView.builder(
                itemCount: widget.product.reviews.length,
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                itemBuilder: (context, index) {
                  return Container(
                    width: double.infinity,
                    padding: EdgeInsets.all(10),
                    margin: EdgeInsets.all(3),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: Colors.grey),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              widget.product.reviews[index].reviewerName
                                  .toString(),
                            ),
                            // Text(
                            //   widget.product.reviews[index].rating.toString(),
                            // ),
                            StarRating(
                              rating: widget.product.reviews[index].rating!
                                  .toDouble(),
                            ),
                          ],
                        ),
                        Text(
                          (widget.product.reviews[index].reviewerEmail
                              .toString()),
                        ),
                        SizedBox(height: 10),
                        Text(widget.product.reviews[index].comment.toString()),
                      ],
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
