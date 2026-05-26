FROM public.ecr.aws/lambda/python:3.11

# Copiar requirements e instalar dependencias
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# Copiar el código de la aplicación
COPY app.py .

# Handler: archivo.variable_mangum
CMD ["app.mangum_handler"]
