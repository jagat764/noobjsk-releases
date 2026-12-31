.class public Lz8/e1;
.super Ljava/lang/Object;
.source "r8-map-id-72e9e9c5589f18e1ed13a69d3e7c73b2e3d9ffd57fb58e63d1f1ce592633c5db"


# instance fields
.field public final a:[C

.field public final b:Ljava/lang/StringBuilder;

.field public c:Ljava/io/InputStreamReader;

.field public d:I

.field public e:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    const/4 v0, 0x1

    .line 5
    new-array v0, v0, [C

    .line 6
    .line 7
    iput-object v0, p0, Lz8/e1;->a:[C

    .line 8
    .line 9
    new-instance v0, Ljava/lang/StringBuilder;

    .line 10
    .line 11
    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 12
    .line 13
    .line 14
    iput-object v0, p0, Lz8/e1;->b:Ljava/lang/StringBuilder;

    .line 15
    .line 16
    const/4 v0, 0x0

    .line 17
    iput-object v0, p0, Lz8/e1;->c:Ljava/io/InputStreamReader;

    .line 18
    .line 19
    const/4 v1, -0x1

    .line 20
    iput v1, p0, Lz8/e1;->d:I

    .line 21
    .line 22
    iput-object v0, p0, Lz8/e1;->e:Ljava/lang/String;

    .line 23
    .line 24
    return-void
.end method

.method public static g(Ljava/lang/StringBuilder;)V
    .locals 4

    .line 1
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->length()I

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    const/4 v1, 0x0

    .line 6
    const/4 v2, 0x0

    .line 7
    :goto_0
    if-ge v2, v0, :cond_0

    .line 8
    .line 9
    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->charAt(I)C

    .line 10
    .line 11
    .line 12
    move-result v3

    .line 13
    invoke-static {v3}, Ljava/lang/Character;->isWhitespace(C)Z

    .line 14
    .line 15
    .line 16
    move-result v3

    .line 17
    if-eqz v3, :cond_0

    .line 18
    .line 19
    add-int/lit8 v2, v2, 0x1

    .line 20
    .line 21
    goto :goto_0

    .line 22
    :cond_0
    :goto_1
    if-ge v2, v0, :cond_1

    .line 23
    .line 24
    add-int/lit8 v3, v0, -0x1

    .line 25
    .line 26
    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->charAt(I)C

    .line 27
    .line 28
    .line 29
    move-result v3

    .line 30
    invoke-static {v3}, Ljava/lang/Character;->isWhitespace(C)Z

    .line 31
    .line 32
    .line 33
    move-result v3

    .line 34
    if-eqz v3, :cond_1

    .line 35
    .line 36
    add-int/lit8 v0, v0, -0x1

    .line 37
    .line 38
    goto :goto_1

    .line 39
    :cond_1
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->length()I

    .line 40
    .line 41
    .line 42
    move-result v3

    .line 43
    invoke-virtual {p0, v0, v3}, Ljava/lang/StringBuilder;->delete(II)Ljava/lang/StringBuilder;

    .line 44
    .line 45
    .line 46
    invoke-virtual {p0, v1, v2}, Ljava/lang/StringBuilder;->delete(II)Ljava/lang/StringBuilder;

    .line 47
    .line 48
    .line 49
    return-void
.end method


# virtual methods
.method public a()Ljava/lang/String;
    .locals 1

    .line 1
    iget-object v0, p0, Lz8/e1;->e:Ljava/lang/String;

    .line 2
    .line 3
    return-object v0
.end method

.method public b(Ljava/lang/String;)Ljava/lang/String;
    .locals 6

    .line 1
    iget-object v0, p0, Lz8/e1;->e:Ljava/lang/String;

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    if-eqz v0, :cond_3

    .line 5
    .line 6
    if-eqz p1, :cond_3

    .line 7
    .line 8
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    .line 9
    .line 10
    .line 11
    move-result v0

    .line 12
    if-nez v0, :cond_3

    .line 13
    .line 14
    iget-object v0, p0, Lz8/e1;->e:Ljava/lang/String;

    .line 15
    .line 16
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    .line 17
    .line 18
    .line 19
    move-result v0

    .line 20
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    .line 21
    .line 22
    .line 23
    move-result v2

    .line 24
    if-lt v0, v2, :cond_3

    .line 25
    .line 26
    iget-object v0, p0, Lz8/e1;->e:Ljava/lang/String;

    .line 27
    .line 28
    const/4 v2, 0x0

    .line 29
    invoke-virtual {v0, v2}, Ljava/lang/String;->charAt(I)C

    .line 30
    .line 31
    .line 32
    move-result v0

    .line 33
    const/16 v2, 0x3c

    .line 34
    .line 35
    if-eq v0, v2, :cond_0

    .line 36
    .line 37
    goto :goto_0

    .line 38
    :cond_0
    iget-object v0, p0, Lz8/e1;->e:Ljava/lang/String;

    .line 39
    .line 40
    new-instance v2, Ljava/lang/StringBuilder;

    .line 41
    .line 42
    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 43
    .line 44
    .line 45
    const-string v3, " "

    .line 46
    .line 47
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 48
    .line 49
    .line 50
    sget-object v4, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    .line 51
    .line 52
    invoke-virtual {p1, v4}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    .line 53
    .line 54
    .line 55
    move-result-object v5

    .line 56
    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 57
    .line 58
    .line 59
    const-string v5, "=\""

    .line 60
    .line 61
    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 62
    .line 63
    .line 64
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 65
    .line 66
    .line 67
    move-result-object v2

    .line 68
    invoke-virtual {v0, v2}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    .line 69
    .line 70
    .line 71
    move-result v0

    .line 72
    if-gez v0, :cond_1

    .line 73
    .line 74
    iget-object v0, p0, Lz8/e1;->e:Ljava/lang/String;

    .line 75
    .line 76
    new-instance v2, Ljava/lang/StringBuilder;

    .line 77
    .line 78
    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 79
    .line 80
    .line 81
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 82
    .line 83
    .line 84
    invoke-virtual {p1, v4}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    .line 85
    .line 86
    .line 87
    move-result-object v3

    .line 88
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 89
    .line 90
    .line 91
    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 92
    .line 93
    .line 94
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 95
    .line 96
    .line 97
    move-result-object v2

    .line 98
    invoke-virtual {v0, v2}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    .line 99
    .line 100
    .line 101
    move-result v0

    .line 102
    :cond_1
    if-lez v0, :cond_3

    .line 103
    .line 104
    iget-object v2, p0, Lz8/e1;->e:Ljava/lang/String;

    .line 105
    .line 106
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    .line 107
    .line 108
    .line 109
    move-result v2

    .line 110
    add-int/lit8 v3, v0, 0x1

    .line 111
    .line 112
    if-le v2, v3, :cond_3

    .line 113
    .line 114
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    .line 115
    .line 116
    .line 117
    move-result p1

    .line 118
    add-int/lit8 p1, p1, 0x3

    .line 119
    .line 120
    add-int/2addr v0, p1

    .line 121
    iget-object p1, p0, Lz8/e1;->e:Ljava/lang/String;

    .line 122
    .line 123
    const-string v2, "\" "

    .line 124
    .line 125
    invoke-virtual {p1, v2, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;I)I

    .line 126
    .line 127
    .line 128
    move-result p1

    .line 129
    if-gez p1, :cond_2

    .line 130
    .line 131
    iget-object p1, p0, Lz8/e1;->e:Ljava/lang/String;

    .line 132
    .line 133
    const-string v2, "\">"

    .line 134
    .line 135
    invoke-virtual {p1, v2, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;I)I

    .line 136
    .line 137
    .line 138
    move-result p1

    .line 139
    :cond_2
    if-le p1, v0, :cond_3

    .line 140
    .line 141
    iget-object v1, p0, Lz8/e1;->e:Ljava/lang/String;

    .line 142
    .line 143
    invoke-virtual {v1, v0, p1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    .line 144
    .line 145
    .line 146
    move-result-object p1

    .line 147
    const-string v0, "\\\""

    .line 148
    .line 149
    const-string v1, "\""

    .line 150
    .line 151
    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    .line 152
    .line 153
    .line 154
    move-result-object p1

    .line 155
    return-object p1

    .line 156
    :cond_3
    :goto_0
    return-object v1
.end method

.method public final c(Ljava/lang/String;)I
    .locals 3

    .line 1
    if-eqz p1, :cond_2

    .line 2
    .line 3
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    if-nez v0, :cond_2

    .line 8
    .line 9
    const/4 v0, 0x0

    .line 10
    invoke-virtual {p1, v0}, Ljava/lang/String;->charAt(I)C

    .line 11
    .line 12
    .line 13
    move-result v0

    .line 14
    const/16 v1, 0x3c

    .line 15
    .line 16
    if-ne v0, v1, :cond_1

    .line 17
    .line 18
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    .line 19
    .line 20
    .line 21
    move-result v0

    .line 22
    const/4 v1, 0x1

    .line 23
    sub-int/2addr v0, v1

    .line 24
    invoke-virtual {p1, v0}, Ljava/lang/String;->charAt(I)C

    .line 25
    .line 26
    .line 27
    move-result v0

    .line 28
    const/16 v2, 0x3e

    .line 29
    .line 30
    if-ne v0, v2, :cond_1

    .line 31
    .line 32
    invoke-virtual {p1, v1}, Ljava/lang/String;->charAt(I)C

    .line 33
    .line 34
    .line 35
    move-result p1

    .line 36
    const/16 v0, 0x2f

    .line 37
    .line 38
    if-ne p1, v0, :cond_0

    .line 39
    .line 40
    const/4 p1, 0x3

    .line 41
    return p1

    .line 42
    :cond_0
    const/4 p1, 0x2

    .line 43
    return p1

    .line 44
    :cond_1
    const/4 p1, 0x4

    .line 45
    return p1

    .line 46
    :cond_2
    new-instance p1, Ljava/lang/NullPointerException;

    .line 47
    .line 48
    const-string v0, "element == null || element.isEmpty()"

    .line 49
    .line 50
    invoke-direct {p1, v0}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    .line 51
    .line 52
    .line 53
    throw p1
.end method

.method public d()I
    .locals 4

    .line 1
    iget v0, p0, Lz8/e1;->d:I

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    const/4 v2, -0x1

    .line 5
    if-ne v0, v2, :cond_0

    .line 6
    .line 7
    iput v1, p0, Lz8/e1;->d:I

    .line 8
    .line 9
    return v1

    .line 10
    :cond_0
    iget-object v0, p0, Lz8/e1;->c:Ljava/io/InputStreamReader;

    .line 11
    .line 12
    iget-object v3, p0, Lz8/e1;->a:[C

    .line 13
    .line 14
    invoke-virtual {v0, v3}, Ljava/io/Reader;->read([C)I

    .line 15
    .line 16
    .line 17
    move-result v0

    .line 18
    if-eq v0, v2, :cond_2

    .line 19
    .line 20
    iget-object v0, p0, Lz8/e1;->a:[C

    .line 21
    .line 22
    aget-char v0, v0, v1

    .line 23
    .line 24
    const/16 v3, 0x3c

    .line 25
    .line 26
    if-ne v0, v3, :cond_1

    .line 27
    .line 28
    invoke-virtual {p0}, Lz8/e1;->e()Z

    .line 29
    .line 30
    .line 31
    move-result v0

    .line 32
    if-eqz v0, :cond_1

    .line 33
    .line 34
    iget-object v0, p0, Lz8/e1;->b:Ljava/lang/StringBuilder;

    .line 35
    .line 36
    iget-object v2, p0, Lz8/e1;->a:[C

    .line 37
    .line 38
    aget-char v1, v2, v1

    .line 39
    .line 40
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 41
    .line 42
    .line 43
    iget v0, p0, Lz8/e1;->d:I

    .line 44
    .line 45
    return v0

    .line 46
    :cond_1
    iget-object v0, p0, Lz8/e1;->b:Ljava/lang/StringBuilder;

    .line 47
    .line 48
    iget-object v3, p0, Lz8/e1;->a:[C

    .line 49
    .line 50
    aget-char v3, v3, v1

    .line 51
    .line 52
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 53
    .line 54
    .line 55
    iget-object v0, p0, Lz8/e1;->a:[C

    .line 56
    .line 57
    aget-char v0, v0, v1

    .line 58
    .line 59
    const/16 v3, 0x3e

    .line 60
    .line 61
    if-ne v0, v3, :cond_0

    .line 62
    .line 63
    invoke-virtual {p0}, Lz8/e1;->e()Z

    .line 64
    .line 65
    .line 66
    move-result v0

    .line 67
    if-eqz v0, :cond_0

    .line 68
    .line 69
    iget v0, p0, Lz8/e1;->d:I

    .line 70
    .line 71
    return v0

    .line 72
    :cond_2
    const/4 v0, 0x1

    .line 73
    return v0
.end method

.method public final e()Z
    .locals 8

    .line 1
    iget-object v0, p0, Lz8/e1;->b:Ljava/lang/StringBuilder;

    .line 2
    .line 3
    invoke-static {v0}, Lz8/e1;->g(Ljava/lang/StringBuilder;)V

    .line 4
    .line 5
    .line 6
    iget-object v0, p0, Lz8/e1;->b:Ljava/lang/StringBuilder;

    .line 7
    .line 8
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    .line 9
    .line 10
    .line 11
    move-result v0

    .line 12
    const/4 v1, 0x0

    .line 13
    if-nez v0, :cond_0

    .line 14
    .line 15
    return v1

    .line 16
    :cond_0
    iget-object v2, p0, Lz8/e1;->b:Ljava/lang/StringBuilder;

    .line 17
    .line 18
    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->charAt(I)C

    .line 19
    .line 20
    .line 21
    move-result v2

    .line 22
    const/16 v3, 0x3c

    .line 23
    .line 24
    const/4 v4, 0x1

    .line 25
    if-ne v2, v3, :cond_c

    .line 26
    .line 27
    const/4 v2, 0x1

    .line 28
    :goto_0
    const/16 v5, 0x2d

    .line 29
    .line 30
    if-ge v2, v0, :cond_4

    .line 31
    .line 32
    iget-object v3, p0, Lz8/e1;->b:Ljava/lang/StringBuilder;

    .line 33
    .line 34
    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->charAt(I)C

    .line 35
    .line 36
    .line 37
    move-result v3

    .line 38
    const/16 v6, 0x3a

    .line 39
    .line 40
    if-eq v3, v6, :cond_3

    .line 41
    .line 42
    const/16 v6, 0x21

    .line 43
    .line 44
    if-eq v3, v6, :cond_3

    .line 45
    .line 46
    if-eq v3, v5, :cond_3

    .line 47
    .line 48
    const/16 v6, 0x2f

    .line 49
    .line 50
    if-eq v3, v6, :cond_3

    .line 51
    .line 52
    const/16 v6, 0x61

    .line 53
    .line 54
    if-lt v3, v6, :cond_1

    .line 55
    .line 56
    const/16 v6, 0x7a

    .line 57
    .line 58
    if-le v3, v6, :cond_3

    .line 59
    .line 60
    :cond_1
    const/16 v6, 0x41

    .line 61
    .line 62
    if-lt v3, v6, :cond_2

    .line 63
    .line 64
    const/16 v6, 0x5a

    .line 65
    .line 66
    if-le v3, v6, :cond_3

    .line 67
    .line 68
    :cond_2
    const/16 v6, 0x30

    .line 69
    .line 70
    if-lt v3, v6, :cond_4

    .line 71
    .line 72
    const/16 v6, 0x39

    .line 73
    .line 74
    if-le v3, v6, :cond_3

    .line 75
    .line 76
    goto :goto_1

    .line 77
    :cond_3
    add-int/lit8 v2, v2, 0x1

    .line 78
    .line 79
    goto :goto_0

    .line 80
    :cond_4
    :goto_1
    const/16 v6, 0x20

    .line 81
    .line 82
    if-ne v3, v6, :cond_5

    .line 83
    .line 84
    iget-object v3, p0, Lz8/e1;->b:Ljava/lang/StringBuilder;

    .line 85
    .line 86
    add-int/lit8 v6, v0, -0x1

    .line 87
    .line 88
    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->charAt(I)C

    .line 89
    .line 90
    .line 91
    move-result v3

    .line 92
    :cond_5
    const/16 v6, 0x3e

    .line 93
    .line 94
    if-eq v3, v6, :cond_6

    .line 95
    .line 96
    return v1

    .line 97
    :cond_6
    const/4 v3, 0x0

    .line 98
    :goto_2
    add-int/lit8 v6, v0, -0x1

    .line 99
    .line 100
    if-ge v2, v6, :cond_b

    .line 101
    .line 102
    iget-object v6, p0, Lz8/e1;->b:Ljava/lang/StringBuilder;

    .line 103
    .line 104
    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->charAt(I)C

    .line 105
    .line 106
    .line 107
    move-result v6

    .line 108
    const/16 v7, 0x5c

    .line 109
    .line 110
    if-ne v6, v7, :cond_7

    .line 111
    .line 112
    add-int/lit8 v2, v2, 0x1

    .line 113
    .line 114
    goto :goto_3

    .line 115
    :cond_7
    const/16 v7, 0x22

    .line 116
    .line 117
    if-eq v6, v7, :cond_8

    .line 118
    .line 119
    const/16 v7, 0x27

    .line 120
    .line 121
    if-ne v6, v7, :cond_a

    .line 122
    .line 123
    :cond_8
    rem-int/lit8 v7, v3, 0x2

    .line 124
    .line 125
    if-nez v7, :cond_9

    .line 126
    .line 127
    move v5, v6

    .line 128
    :cond_9
    if-ne v6, v5, :cond_a

    .line 129
    .line 130
    add-int/lit8 v3, v3, 0x1

    .line 131
    .line 132
    :cond_a
    :goto_3
    add-int/2addr v2, v4

    .line 133
    goto :goto_2

    .line 134
    :cond_b
    rem-int/lit8 v3, v3, 0x2

    .line 135
    .line 136
    if-eqz v3, :cond_c

    .line 137
    .line 138
    return v1

    .line 139
    :cond_c
    iget-object v2, p0, Lz8/e1;->b:Ljava/lang/StringBuilder;

    .line 140
    .line 141
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 142
    .line 143
    .line 144
    move-result-object v2

    .line 145
    iput-object v2, p0, Lz8/e1;->e:Ljava/lang/String;

    .line 146
    .line 147
    invoke-virtual {p0, v2}, Lz8/e1;->c(Ljava/lang/String;)I

    .line 148
    .line 149
    .line 150
    move-result v2

    .line 151
    iput v2, p0, Lz8/e1;->d:I

    .line 152
    .line 153
    iget-object v2, p0, Lz8/e1;->b:Ljava/lang/StringBuilder;

    .line 154
    .line 155
    invoke-virtual {v2, v1, v0}, Ljava/lang/StringBuilder;->delete(II)Ljava/lang/StringBuilder;

    .line 156
    .line 157
    .line 158
    return v4
.end method

.method public f(Ljava/io/InputStream;)V
    .locals 1

    .line 1
    if-eqz p1, :cond_0

    .line 2
    .line 3
    new-instance v0, Ljava/io/InputStreamReader;

    .line 4
    .line 5
    invoke-direct {v0, p1}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    .line 6
    .line 7
    .line 8
    iput-object v0, p0, Lz8/e1;->c:Ljava/io/InputStreamReader;

    .line 9
    .line 10
    const/4 p1, 0x0

    .line 11
    iput p1, p0, Lz8/e1;->d:I

    .line 12
    .line 13
    return-void

    .line 14
    :cond_0
    new-instance p1, Ljava/lang/NullPointerException;

    .line 15
    .line 16
    const-string v0, "inputStream == null"

    .line 17
    .line 18
    invoke-direct {p1, v0}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    .line 19
    .line 20
    .line 21
    throw p1
.end method
