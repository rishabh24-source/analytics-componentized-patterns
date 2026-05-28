FROM python:3.7

# ensure local python is preferred over distribution python
ENV PATH /usr/local/bin:$PATH

RUN pip3 install fire pyyaml pathlib pandas
RUN pip3 install "kfp<2.0.0"
RUN pip3 install google-cloud-bigquery



