Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797490948;
	b=lW5gaCuhl791MWR1wxI34i+3Soi+p8/ME81dkWENJ1p0trjkF9zKOy0Fs7h/2PUEhbGp
	 g/53M4sjiDAPJ66FAAdJ2arS6UXbNmdiMn3dzCjFmDit6fOKU3LnHRvNOosaSVRey79J9
	 ZccPShGwESXEl+mEVx4SEoRjfwputkZLl5AI6dIaRI1XrXAqUOsLdZLB0k6IYiIm8k7r7
	 rZqodW/aOPqX1KMBB3Xj06WP868tW3v8tGTpxrfYwa7wau2sZ3zj5B2OOxUzsUiUQV4TU
	 oLuB6UFDXKGTMdwXyYMtI/X6agsEAln8Jx+cAFYOV3K2Ggd/Jasw7jugi0gN8YmLZXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797490948;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=tq2a3HHMrMcjC1GANnivyDBNNgXHfpOsOP74ZJ5Utzo=;
	b=008mg84dcbqJHfrJvDZw055j6EF6vE+I6tR+1W1xBxJgNGQ/uWm+AKM6uvM+cZv1RuPs
	 YOXXkDQfcMgKSyqAKCdBUkVpcdG+Ypn826QPJW8QJVx0mX5Nn0iPwKdswfwzN332Rw2L/
	 rFfvcI2XBwM94fVuMxOCiHN5px/mgZcbrRwFxLJ5v0MbnK/lwELqTIsjYDwFN/ssxqAh7
	 uq4JYtRUcmodJkLVUXR/m5ooYbrzWEI3RZgXYBNvMLZreXirrNTcBnyUISTUJGV43IMfw
	 ryj7sUbe+M4TIewnS94gL8dRAJCHS/RL6+HfxYJQq9aI+xbaYo8vHCeMWD54zyIZiag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wc7I9jiN;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A485606A31D
	for <io-uring@vger.kernel.org>; Thu, 17 Dec 2026 07:02:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A485606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wc7I9jiN
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-38431138772so457882eec.1
        for <io-uring@vger.kernel.org>; Wed, 16 Dec 2026 23:02:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797490947; x=1798095747; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tq2a3HHMrMcjC1GANnivyDBNNgXHfpOsOP74ZJ5Utzo=;
        b=wc7I9jiNhRNkkvqQhXbUc1riBLuAYdc5UNV4M650cfIGc6wEaNGIhu5lXs3T9ZUl83
         dIXh8sfKRPOThN0Ln5U6z3IeOZvPnv5K7fdU8HKR+BzKEeTJ2VcTrYqWjFHQ/54srvd9
         Dk1/vDIQcQr83rjAdUpBCVdEjrYdVGLstQxWMQ9vXaF23aSm8ydzLT7CPju1ELX02eIJ
         36eDheTDPOxzTIlSuOnk1ysoo17KGpArqG1xqHZhRKjNrSev07mEuLEpiAvsIRbU/LdB
         2olDkBSThvOWJqsq7EKxiOPHSoxe7wQn8MsaiTEWPCnyDZ561Tp1crKpCzYSwil89oVY
         3BXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797490947; x=1798095747;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tq2a3HHMrMcjC1GANnivyDBNNgXHfpOsOP74ZJ5Utzo=;
        b=gybJlCORbWDDbxXtgL8DW7I36dl8roYTG33HnPGLYIM8p/TGeNlYXYg42xEJwKScBC
         Ta5dS09bjuJRIUA6xlQxTt1LExVE42BzLyP6W+no6lOoH6eNskF3IPTxhNpFYvJ9tGbH
         mh7lbq9keyC2L6DG7e90AlKnNyVk2u/37Hjukn5cmvD+X+tGOYO7iNGdALPQhaXRw71B
         MIqniOjspKeYGbqbgRcgbE96D1lHAVUdYq07LSWKTj8hGdCgn4gI6+gTPg4tShvk1qtk
         rfYIENo5SK4DSY2Ug5dNKiIum+O2xJBwSfmby+sD0xoXJp6TNi2zBUkftbhSLcudomhT
         GzIw==
X-Gm-Message-State: AB4q+uEdBuVa7TXWIZnJBsvAj9+EZSZ58deGweKAagT6deB+KGCIhaab
	3gDtQNlWbrESi++HpG3puNEfQa0lkrnJBWZSGyJ/KnCCeCXvA+vY7LBz
X-Gm-Gg: AZFdTZeTPbxj/CSHaUbuTsCsMz88Uokpc6DjUc2qiTBVuUCBtBt9rvYRY/UyLaMQ3zj
	5UfvttBA7D4fvt2cGYPCjLlmM7mRNXiUyboS4Tq18M4NPUlmZWxLnDhq7R/WjytdV+9yeLAVdLQ
	5980pnXWdHNHJgricLRej9gYm9aVC3BY2NYeQdVjoaXkKU7le58qKKmUOTyIHS3YpAnTnV9il1a
	WXMWkAwPTBO7VCN0uKPNCNdvgnfvJCAJyBNefhpRUGlH566xIW7c8qPDKJ7gTnaTnO2kFp4Vbwp
	w+2K9bfvfWfTxU7yLLbxirtoDmZJYPJy5vUOVI8X1Dz5umasEyGUGRxAVCPAq8hFg+zBL3bk/9A
	g1OvDrwZFuzJqu/8htnWpwoCcQA17JQM2e2r5QYt7glYAdM7KASOBua4mdvcZy5AnDxtSWELB3a
	8DutsX5KGVLe9+DdOACBgu08XDWW8pCzq0VLFq+wAnH2n05QlCvi3Q0uf/5hQ52CJmUbety/TWp
	LjR6if0/WWpBsR6ZR23u1hurBxXpwZqr6bWX5M5pzg7miqyam5syp7CP6txEI0yp9D+vbD1uciT
	GRupomklRbdAaahLBESZ/38+O6vkA7xFShel3iVRf1m0zvwq0RQGQoynaSX0zFd2e9a7r7s9Cu3
	G2Xsfmx1Vyjf/pBYgmp5F5CeQcDG75cF4Qy++nBZ+9aQ9gCsn6MZXOOsNzevyVUMwKuv7o226zs
	Aszj7EGMYNWafsDq5Htm1BRc/T4UaOnVd6TOH4HYGhLNyIyOemRwlWORfWxfZooGrLJXew8/aK8
	tdS+3XgQC/+4jYw3+1zYNV7Dnr58IjNJ/Kyh0YPvww9vflNenPWzopyd+mzgg1h6ja5PQoZhAt3
	Hj1r+YvZ1fjzq/ltd3pPoJKLrewnwr0wsppGpRJ60OlfhrtC9pMCWvVsLmFJYDOFgyxDFinY
X-Received: by 2002:a05:693c:2d8f:b0:389:d450:8e4d with SMTP id 5a478bee46e88-38a725a4befmr1143859eec.7.1797490947092;
        Wed, 16 Dec 2026 23:02:27 -0800 (PST)
Received: from localhost.localdomain (ip70-179-39-84.sd.sd.cox.net. [70.179.39.84])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a414b0710sm17164850eec.0.2026.12.16.23.02.25
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 16 Dec 2026 23:02:26 -0800 (PST)
From: Artem Andreenko <miolini@gmail.com>
To: Pavel Begunkov <asml.silence@gmail.com>,
	Jens Axboe <axboe@kernel.dk>
Cc: io-uring@vger.kernel.org,
	Artem Andreenko <miolini@gmail.com>
Subject: Re: [RFC PATCH v2] io_uring/loop: add timeout support for BPF event loops
Date: Wed, 16 Dec 2026 23:02:24 -0800
Message-ID: <20261217070224.56209-1-miolini@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <5b8b599d-c8f2-4b12-8918-8eb68da90e48@gmail.com>
References: <5b8b599d-c8f2-4b12-8918-8eb68da90e48@gmail.com>
X-Mailing-List: io-uring@vger.kernel.org
List-Id: <io-uring.vger.kernel.org>
List-Post: <mailto:io-uring@vger.kernel.org>
List-Help: <mailto:io-uring+help@vger.kernel.org>
List-Subscribe: <mailto:io-uring+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:io-uring+unsubscribe@vger.kernel.org>
List-Owner: <mailto:io-uring+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Wed, 16 Dec 2026 12:38:47 +0000, Pavel Begunkov wrote:
> Let's hold off, I'll take a look in the evening. The reason I didn't
> push through same approach is because it wasn't covering all cases.
> I need to dig out what I had after.

Sounds good, curious to hear what cases it missed. Happy to rework the
patch once you dig it up.
