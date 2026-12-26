Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798254948;
	b=PUf0rCQ2YAMzL9UDNWhVWz4cS2KL+fuKekaGyIZr9DC6krWWyV+iJ0BFxVxUDZkQiGe/
	 jF6awThJZJzC6U30zxFmSnx50IORKaNb4wXU5LsryIpjg6QAxoUPPV0k3CxnVA/KzmTKB
	 wlY+v5fcCFxoJyAH5yw8h6hTD6lowXvjZbKDJpHhwFNWQhkT2cjCV7Jp5fcrFgpz9MShf
	 ddod8nKSnhlaQZ88JOOvqeGUaZSKlwr32zFzJAmCPinoYV83Msr7W/+fNQwBj5bxltc66
	 SEhD8FTrCeq7TJYvZiEVmNEiiBxIkaZKzPrbip299HQYZiJXD9EmHti+MycDYPx+9Vg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798254948;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ge4Njga+iymO5MXmKVKcbhoXEBxBSznuY0X1IL1GBtk=;
	b=Kmp57401eqAs+ooaPuR63cZUKY2CsKxBqaVjiGNxSVY74QQbeC8cPULE3azieXlacC+6
	 K+4mDnkF6prRcxn61RlKwZuhrw+o75ZdzLQ2PBCEehJnUUYakx964kkK17AoYiXfqXREC
	 4GjQw/gKu+hIi72ExT4LjKmpYY/1Z0v73rOMkjbIEVMLTZ4sPp6YIunpa5Ffcuq6W4eCN
	 oM2TwkOmC/glEH6TXsf0vN4IFtMXOgQ0F7WD30ze2qOGnRTIHxQ9tu2dgbL/fo2Km8rOg
	 MPxqvzAX0y30HpbAdojRUCkK8NGDPnz3pRBLb51MfzTZdBQbkR/UVaUyGFZ1EpoQROw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=M88wMLZG;
	arc=none smtp.remote-ip=209.85.161.51
Received: from mail-oo1-f51.google.com (mail-oo1-f51.google.com [209.85.161.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96A16606A320
	for <io-uring@vger.kernel.org>; Sat, 26 Dec 2026 03:15:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96A16606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=M88wMLZG
Received: by mail-oo1-f51.google.com with SMTP id 006d021491bc7-720bbdbdbfbso2040667eaf.3
        for <io-uring@vger.kernel.org>; Fri, 25 Dec 2026 19:15:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798254947; x=1798859747; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ge4Njga+iymO5MXmKVKcbhoXEBxBSznuY0X1IL1GBtk=;
        b=M88wMLZG2SRTbcr3zU+1y2txI07uAPzoPIbq81pVWCrOGDV4ewn6Dx1zGYRtBOpog9
         S6cz8Zv31MHg71P7IE/xh5K0kxqYaNexqmOqT17y+dnsw2YR8xjBFdVnWQMyyagv/S2Q
         6S8gnbRkY12KbdwyMokBV5czY5GAT+zm94X8iLkrYMJhccGrou83hvkdOlTSIEXjCBLB
         VXLNFI1W1Zlu8G6ZguD0ws/LL3ZyBjXuSrG3/NKHp/tnsSmlMiXi826HLwSafntCEGe6
         okHVbLwSwV6k6DRAWVeEimJtjVrxweMakDt6lQuZFJNoWAO16h9XFpRLxyi6sBAqaKJl
         SSXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798254947; x=1798859747;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ge4Njga+iymO5MXmKVKcbhoXEBxBSznuY0X1IL1GBtk=;
        b=IYuMDwOhX4jZmE/qW8RDgjFk6HdwtFEpEbHuAcQa+lecj8YEsaOQRlr3sjn7cEmiQ/
         PoHR000kPeNEnkBQbon9QYURdD0XEwYLY1hMP/4zs32D2cxSBEa9AyajMnoB5R/uz6vJ
         XOQQiesGmxMJG4MqWgfvAjB0Xj8ijZP/5/HXC3BgTOeiKcQiyWwkyQByuq21TmUhuAgC
         rL0oKTEcA9JEzN+m0/eVCWtPfR8gulHX9wocfC4cgrFc+mW8OLJpZnuLhiWGDWqc/VCO
         WwFd8EmBcm3b6w1KRHr4McSbg00rqhilOs2QB2QzeTl/S8w8SZdp6eCHBsrMPPn9fMRD
         pQZA==
X-Gm-Message-State: AB4q+uHyHXF5jjEG7KTu6dfPmcik3igsX3gbkEgSY+FQ9pFYOCUIbGn1
	snes+2RaKQ6tFMlvNrvO1ntqn4SHxocgOfMqsB6Tklx4pB9t9WaX37gsBdJFaoiHutQ=
X-Gm-Gg: AZFdTZeqLI/CF8ZOhM/TIyQaC1B+2W9hOXykp5RwIAck+AUJIiKYZPSygY4S7wVULRw
	lOMqn2o9D1/S0cznQ93I7Nuuw7xWK4hCZMVgigtfjKvaAViXtmpqKXsOdjj3Ui9+cb7XDEJ9U+y
	BQvVi4VihTX1dOUNk/t26LWdROCgqAl1C7E8+Qo0u84ZO7Nk8//eTPb/nhb593XMJbYocfLbgtE
	nfgxfqBXE/omjh06hdXakXZLC4PbbXp2RLmui5nZ9CAuVn+jTRY7NN5cqJbHz/qIQD6u6FLOCBg
	4rAnCRzhT6Gpw2CFCpGq0urHs8ZZ+eiRciY2SGenb3NLc2l+3PU785BjNwP6JZmVTgjFy5+Shnb
	RKxvi1hRolkSmRZyMHMB/MYOZptW+O7aRapnbj48aYKO5usuMDzS8zVyRL8yxSMjOfz3tHgpvJO
	tz/96Yho1rf5aX2e6nDh3ZnQOl6pcdg3dCzJ2dMXTlq3gowKw8iMF+c6V6QPXTYCTGpOgcpdOgB
	MZbdgmbVehZmNObeNe/arslzyDmk4KGgOoAftiNjKQmHy51jG9wqy9wCkb9rKPHjX3TFx8o5/yq
	uZbg1f+gFAntzEY4ijtjwmm9EcIU4MudCyVbMhWm/TB7O6apesTUOyFNpzJhWW8lQcJJVFInI4/
	4xZHMsYSv4qee4wtM+8H2qP2V+SPpPKgDLgcaPFcfwwcjH0Bbj5agM2wrpA==
X-Received: by 2002:a05:6820:60c:b0:6f8:2e98:cfe3 with SMTP id 006d021491bc7-73abcd62b47mr11148021eaf.10.1798254947341;
        Fri, 25 Dec 2026 19:15:47 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-528f7acbbb8sm770588fac.1.2026.12.25.19.15.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 19:15:45 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 6.18.y 10/17] io_uring: restore fixed files when pipe setup fails
Date: Sat, 26 Dec 2026 03:15:12 +0000
Message-ID: <20261226031519.3145372-11-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261226031519.3145372-1-axboe@kernel.dk>
References: <20261226031519.3145372-1-axboe@kernel.dk>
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

From: Shawn Shao <shawnq1@163.com>

Commit de2d3e9987c79e8ba896ad99e94784a6a197165c upstream.

When IORING_OP_PIPE replaces fixed-file slots and the caller supplies an
invalid output pointer, the request returns -EFAULT after installing the
pipe endpoints. The rollback removes those endpoints but does not restore
the previous resource nodes, so subsequent operations on the old slots
fail with -EBADF. Failure to install the second endpoint has the same
partial-replacement problem.

Keep references to the old nodes until the operation commits. On failure,
remove installed endpoints and restore replaced nodes and the allocation
hint; on success, release the saved references.

Fixes: 53db8a71ecb4 ("io_uring: add support for IORING_OP_PIPE")
Signed-off-by: Shawn Shao <shawnq1@163.com>
Link: https://patch.msgid.link/20261214055756.835175-1-shawnq1@163.com
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 io_uring/openclose.c | 37 +++++++++++++++++++++++++++++++++----
 1 file changed, 33 insertions(+), 4 deletions(-)

diff --git a/io_uring/openclose.c b/io_uring/openclose.c
index a7ad98952d0a..a5d77870fad8 100644
--- a/io_uring/openclose.c
+++ b/io_uring/openclose.c
@@ -336,8 +336,13 @@ static int io_pipe_fixed(struct io_kiocb *req, struct file **files,
 {
 	struct io_pipe *p = io_kiocb_to_cmd(req, struct io_pipe);
 	struct io_ring_ctx *ctx = req->ctx;
+	struct io_rsrc_data *data = &ctx->file_table.data;
+	struct io_rsrc_node *old_nodes[2] = {};
+	unsigned int old_slots[2] = {};
+	unsigned long alloc_hint;
 	bool alloc_slot;
 	int ret, fds[2] = { -1, -1 };
+	unsigned int i;
 	int slot = p->file_slot;
 
 	if (p->flags & O_CLOEXEC)
@@ -346,6 +351,17 @@ static int io_pipe_fixed(struct io_kiocb *req, struct file **files,
 	alloc_slot = slot == IORING_FILE_INDEX_ALLOC;
 
 	io_ring_submit_lock(ctx, issue_flags);
+	alloc_hint = ctx->file_table.alloc_hint;
+
+	if (!alloc_slot && slot > 0) {
+		old_slots[0] = slot - 1;
+		old_slots[1] = slot;
+		for (i = 0; i < ARRAY_SIZE(old_nodes); i++) {
+			old_nodes[i] = io_rsrc_node_lookup(data, old_slots[i]);
+			if (old_nodes[i])
+				old_nodes[i]->refs++;
+		}
+	}
 
 	ret = __io_fixed_fd_install(ctx, files[0], slot);
 	if (ret < 0)
@@ -371,16 +387,29 @@ static int io_pipe_fixed(struct io_kiocb *req, struct file **files,
 	 * they must still hold what was put there.
 	 */
 	if (!copy_to_user(p->fds, fds, sizeof(fds))) {
+		for (i = 0; i < ARRAY_SIZE(old_nodes); i++) {
+			if (old_nodes[i])
+				io_put_rsrc_node(ctx, old_nodes[i]);
+		}
 		io_ring_submit_unlock(ctx, issue_flags);
 		return 0;
 	}
 
 	ret = -EFAULT;
 err:
-	if (fds[0] != -1)
-		io_fixed_fd_remove(ctx, fds[0]);
-	if (fds[1] != -1)
-		io_fixed_fd_remove(ctx, fds[1]);
+	for (i = 0; i < ARRAY_SIZE(fds); i++) {
+		if (fds[i] != -1) {
+			io_fixed_fd_remove(ctx, fds[i]);
+			if (old_nodes[i]) {
+				data->nodes[old_slots[i]] = old_nodes[i];
+				io_file_bitmap_set(&ctx->file_table, old_slots[i]);
+				old_nodes[i] = NULL;
+			}
+		}
+		if (old_nodes[i])
+			io_put_rsrc_node(ctx, old_nodes[i]);
+	}
+	ctx->file_table.alloc_hint = alloc_hint;
 	io_ring_submit_unlock(ctx, issue_flags);
 	return ret;
 }
-- 
2.55.0

